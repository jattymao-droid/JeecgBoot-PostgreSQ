package org.jeecg.common.exception;

import cn.hutool.core.util.ObjectUtil;
import jakarta.annotation.Resource;
import jakarta.servlet.http.HttpServletRequest;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.exception.ExceptionUtils;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.authz.AuthorizationException;
import org.apache.shiro.authz.UnauthorizedException;
import org.jeecg.common.api.dto.LogDTO;
import org.jeecg.common.api.vo.Result;
import org.jeecg.common.constant.CommonConstant;
import org.jeecg.common.constant.enums.ClientTerminalTypeEnum;
import org.jeecg.common.enums.SentinelErrorInfoEnum;
import org.jeecg.common.system.vo.LoginUser;
import org.jeecg.common.util.BrowserUtils;
import org.jeecg.common.util.IpUtils;
import org.jeecg.common.util.SpringContextUtils;
import org.jeecg.common.util.oConvertUtils;
import org.jeecg.modules.base.service.BaseCommonService;
import org.springframework.beans.BeansException;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.data.redis.connection.PoolException;
import org.springframework.http.HttpStatus;
import org.springframework.util.CollectionUtils;
import org.springframework.validation.ObjectError;
import org.springframework.web.HttpRequestMethodNotSupportedException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.multipart.MaxUploadSizeExceededException;
import org.springframework.web.multipart.MultipartException;
import org.springframework.web.servlet.NoHandlerFoundException;

import java.sql.SQLException;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

/**
 * 异常处理器
 * 
 * @Author scott
 * @Date 2019
 */
@RestControllerAdvice
@Slf4j
public class JeecgBootExceptionHandler {

	@Resource
	BaseCommonService baseCommonService;

	@ExceptionHandler(MethodArgumentNotValidException.class)
	public Result<?> handleValidationExceptions(MethodArgumentNotValidException e) {
		log.error(e.getMessage(), e);
		addSysLog(e);
		return Result.error("校验失败！" + e.getBindingResult().getAllErrors().stream().map(ObjectError::getDefaultMessage).collect(Collectors.joining(",")));
	}
	
	/**
	 * 处理自定义异常
	 */
	@ExceptionHandler(JeecgBootException.class)
	public Result<?> handleJeecgBootException(JeecgBootException e){
		log.error(e.getMessage(), e);
		addSysLog(e);
		return Result.error(e.getErrCode(), e.getMessage());
	}
	
	/**
	 * 处理自定义异常
	 */
	@ExceptionHandler(JeecgBootBizTipException.class)
	public Result<?> handleJeecgBootBizTipException(JeecgBootBizTipException e){
		log.error(e.getMessage());
		return Result.error(e.getErrCode(), e.getMessage());
	}

	/**
	 * 处理自定义微服务异常
	 */
	@ExceptionHandler(JeecgCloudException.class)
	public Result<?> handleJeecgCloudException(JeecgCloudException e){
		log.error(e.getMessage(), e);
		addSysLog(e);
		return Result.error(e.getMessage());
	}

	/**
	 * 处理自定义异常
	 */
	@ExceptionHandler(JeecgBoot401Exception.class)
	@ResponseStatus(HttpStatus.UNAUTHORIZED)
	public Result<?> handleJeecgBoot401Exception(JeecgBoot401Exception e){
		log.error(e.getMessage(), e);
		addSysLog(e);
		return new Result(401,e.getMessage());
	}

	@ExceptionHandler(NoHandlerFoundException.class)
	public Result<?> handlerNoFoundException(Exception e) {
		log.error(e.getMessage(), e);
		addSysLog(e);
		return Result.error(404, "路径不存在，请检查路径是否正确");
	}

	@ExceptionHandler(DuplicateKeyException.class)
	public Result<?> handleDuplicateKeyException(DuplicateKeyException e){
		log.error(e.getMessage(), e);
		addSysLog(e);
		return Result.error("数据库中已存在该记录");
	}

	@ExceptionHandler({UnauthorizedException.class, AuthorizationException.class})
	public Result<?> handleAuthorizationException(AuthorizationException e){
		log.error(e.getMessage(), e);
		return Result.noauth("没有权限，请联系管理员分配权限！");
	}

	@ExceptionHandler(Exception.class)
	public Result<?> handleException(Exception e){
		log.error(e.getMessage(), e);
		// 代码逻辑说明: 处理Sentinel限流自定义异常
		Throwable throwable = e.getCause();
		SentinelErrorInfoEnum errorInfoEnum = SentinelErrorInfoEnum.getErrorByException(throwable);
		if (ObjectUtil.isNotEmpty(errorInfoEnum)) {
			return Result.error(errorInfoEnum.getError());
		}
		addSysLog(e);
		return Result.error("操作失败，"+e.getMessage());
	}
	
	/**
	 * @Author 政辉
	 * @param e
	 * @return
	 */
	@ExceptionHandler(HttpRequestMethodNotSupportedException.class)
	public Result<?> httpRequestMethodNotSupportedException(HttpRequestMethodNotSupportedException e){
		StringBuffer sb = new StringBuffer();
		sb.append("不支持");
		sb.append(e.getMethod());
		sb.append("请求方法，");
		sb.append("支持以下");
		String [] methods = e.getSupportedMethods();
		if(methods!=null){
			for(String str:methods){
				sb.append(str);
				sb.append("、");
			}
		}
		log.error(sb.toString(), e);
		//return Result.error("没有权限，请联系管理员授权");
		addSysLog(e);
		return Result.error(405,sb.toString());
	}
	
	 /** 
	  * spring默认上传大小100MB 超出大小捕获异常MaxUploadSizeExceededException 
	  */
    @ExceptionHandler(MaxUploadSizeExceededException.class)
    public Result<?> handleMaxUploadSizeExceededException(MaxUploadSizeExceededException e) {
    	log.error(e.getMessage(), e);
		addSysLog(e);
        return Result.error("文件大小超出10MB限制, 请压缩或降低文件质量! ");
    }

	/**
	 * 处理文件过大异常.
	 * jdk17中的MultipartException异常类已经被拆分成了MultipartException和MaxUploadSizeExceededException
	 * for [QQYUN-11716]上传大图片失败没有精确提示
	 * @param e
	 * @return
	 * @author chenrui
	 * @date 2025/4/8 16:13
	 */
	@ExceptionHandler(MultipartException.class)
	public Result<?> handleMaxUploadSizeExceededException(MultipartException e) {
		Throwable cause = e.getCause();
		if (cause instanceof IllegalStateException) {
			log.error("文件大小超出限制: {}", cause.getMessage(), e);
			addSysLog(e);
			return Result.error("文件大小超出限制, 请压缩或降低文件质量!");
		} else {
			return handleException(e);
		}
	}

    @ExceptionHandler(DataIntegrityViolationException.class)
    public Result<?> handleDataIntegrityViolationException(DataIntegrityViolationException e) {
    	log.error(e.getMessage(), e);
		addSysLog(e);
        Throwable root = ExceptionUtils.getRootCause(e);
        String msg = buildDataIntegrityViolationMessage(root);
        return Result.error(msg);
    }

    @ExceptionHandler(PoolException.class)
    public Result<?> handlePoolException(PoolException e) {
    	log.error(e.getMessage(), e);
		addSysLog(e);
        return Result.error("Redis 连接异常!");
    }


	/**
	 * SQL注入风险，全局异常处理
	 *
	 * @param exception
	 * @return
	 */
	@ExceptionHandler(JeecgSqlInjectionException.class)
	public Result<?> handleSQLException(Exception exception) {
		String msg = exception.getMessage().toLowerCase();
		final String extractvalue = "extractvalue";
		final String updatexml = "updatexml";
		boolean hasSensitiveInformation = msg.indexOf(extractvalue) >= 0 || msg.indexOf(updatexml) >= 0;
		if (msg != null && hasSensitiveInformation) {
			log.error("校验失败，存在SQL注入风险！{}", msg);
			return Result.error("校验失败，存在SQL注入风险！");
		}
		addSysLog(exception);
		return Result.error("校验失败，存在SQL注入风险！" + msg);
	}

	private static String buildDataIntegrityViolationMessage(Throwable root) {
		if (root instanceof SQLException sqlEx) {
			String sqlState = sqlEx.getSQLState();
			String raw = oConvertUtils.getString(sqlEx.getMessage());
			String postgresMsg = tryParsePostgresIntegrityMessage(sqlState, raw);
			if (oConvertUtils.isNotEmpty(postgresMsg)) {
				return postgresMsg;
			}
		}
		return "执行数据库异常：数据违反完整性约束（如唯一约束、非空限制、字段超长、外键约束等）";
	}

	private static String tryParsePostgresIntegrityMessage(String sqlState, String raw) {
		if (oConvertUtils.isEmpty(sqlState) || oConvertUtils.isEmpty(raw)) {
			return null;
		}

		if ("23505".equals(sqlState)) {
			String constraint = matchFirst(raw, "violates unique constraint \"([^\"]+)\"");
			if (oConvertUtils.isNotEmpty(constraint)) {
				return "数据重复，违反唯一约束：" + constraint;
			}
			return "数据重复，违反唯一约束";
		}

		if ("23502".equals(sqlState)) {
			String column = matchFirst(raw, "null value in column \"([^\"]+)\" violates not-null constraint");
			if (oConvertUtils.isNotEmpty(column)) {
				return "字段不能为空：" + column;
			}
			return "字段不能为空（违反非空限制）";
		}

		if ("22001".equals(sqlState)) {
			return "字段内容超出长度限制";
		}

		if ("23503".equals(sqlState)) {
			String constraint = matchFirst(raw, "violates foreign key constraint \"([^\"]+)\"");
			if (oConvertUtils.isNotEmpty(constraint)) {
				return "违反外键约束：" + constraint + "（请检查关联数据是否存在）";
			}
			return "违反外键约束（请检查关联数据是否存在）";
		}

		if ("23514".equals(sqlState)) {
			String constraint = matchFirst(raw, "violates check constraint \"([^\"]+)\"");
			if (oConvertUtils.isNotEmpty(constraint)) {
				return "违反检查约束：" + constraint;
			}
			return "违反检查约束";
		}

		return null;
	}

	private static String matchFirst(String input, String regex) {
		Matcher matcher = Pattern.compile(regex).matcher(input);
		if (!matcher.find()) {
			return null;
		}
		return matcher.group(1);
	}

	/**
	 * 添加异常新系统日志
	 * @param e 异常
	 * @author chenrui
	 * @date 2024/4/22 17:16
	 */
    private void addSysLog(Throwable e) {
        LogDTO log = new LogDTO();
        log.setLogType(CommonConstant.LOG_TYPE_4);
        log.setLogContent(e.getClass().getName()+":"+e.getMessage());
		log.setRequestParam(ExceptionUtils.getStackTrace(e));
        //获取request
        HttpServletRequest request = null;
        try {
            request = SpringContextUtils.getHttpServletRequest();
        } catch (NullPointerException | BeansException ignored) {
        }
        if (null != request) {
			//请求的参数
			if (!isTooBigException(e)) {
				// 文件上传过大异常时不能获取参数,否则会报错
				Map<String, String[]> parameterMap = request.getParameterMap();
				if(!CollectionUtils.isEmpty(parameterMap)) {
					log.setMethod(oConvertUtils.mapToString(request.getParameterMap()));
				}
			}
            // 请求地址
            log.setRequestUrl(request.getRequestURI());
            //设置IP地址
            log.setIp(IpUtils.getIpAddr(request));
            //设置客户端
			if(BrowserUtils.isDesktop(request)){
				log.setClientType(ClientTerminalTypeEnum.PC.getKey());
			}else{
				log.setClientType(ClientTerminalTypeEnum.APP.getKey());
			}
        }

       
		//获取登录用户信息
		LoginUser sysUser = (LoginUser) SecurityUtils.getSubject().getPrincipal();
		if(sysUser!=null){
			log.setUserid(sysUser.getUsername());
			log.setUsername(sysUser.getRealname());

		}

        baseCommonService.addLog(log);
    }

	/**
	 * 是否文件过大异常
	 * for [QQYUN-11716]上传大图片失败没有精确提示
	 * @param e
	 * @return
	 * @author chenrui
	 * @date 2025/4/8 20:21
	 */
	private static boolean isTooBigException(Throwable e) {
		boolean isTooBigException = false;
		if(e instanceof MultipartException){
			Throwable cause = e.getCause();
			if (cause instanceof IllegalStateException){
				isTooBigException = true;
			}
		}
		if(e instanceof MaxUploadSizeExceededException){
			isTooBigException = true;
		}
		return isTooBigException;
	}

}
