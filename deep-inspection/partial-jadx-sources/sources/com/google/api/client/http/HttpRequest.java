package com.google.api.client.http;

import android.support.v4.media.e;
import com.android.systemui.flags.FlagManager;
import com.android.systemui.plugins.WeatherData;
import com.google.api.client.util.LoggingStreamingContent;
import com.google.api.client.util.ObjectParser;
import com.google.api.client.util.Preconditions;
import com.google.api.client.util.Sleeper;
import com.google.api.client.util.StreamingContent;
import com.google.api.client.util.StringUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.transition.data.AppTransitionParams;
import gm.a;
import gm.c;
import gm.g;
import gm.h;
import im.d;
import im.i;
import im.r;
import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.FutureTask;
import java.util.logging.Level;
import java.util.logging.Logger;
import t7.b;

/* JADX INFO: loaded from: classes.dex */
public final class HttpRequest {
    public static final int DEFAULT_NUMBER_OF_RETRIES = 10;
    public static final String USER_AGENT_SUFFIX;
    public static final String VERSION;

    @Deprecated
    private BackOffPolicy backOffPolicy;
    private HttpContent content;
    private HttpEncoding encoding;
    private HttpExecuteInterceptor executeInterceptor;
    private HttpIOExceptionHandler ioExceptionHandler;
    private ObjectParser objectParser;
    private String requestMethod;
    private HttpResponseInterceptor responseInterceptor;
    private boolean suppressUserAgentSuffix;
    private final HttpTransport transport;
    private HttpUnsuccessfulResponseHandler unsuccessfulResponseHandler;
    private GenericUrl url;
    private HttpHeaders headers = new HttpHeaders();
    private HttpHeaders responseHeaders = new HttpHeaders();
    private int numRetries = 10;
    private int contentLoggingLimit = AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON;
    private boolean loggingEnabled = true;
    private boolean curlLoggingEnabled = true;
    private int connectTimeout = 20000;
    private int readTimeout = 20000;
    private int writeTimeout = 0;
    private boolean followRedirects = true;
    private boolean useRawRedirectUrls = false;
    private boolean throwExceptionOnExecuteError = true;

    @Deprecated
    private boolean retryOnExecuteIOException = false;
    private Sleeper sleeper = Sleeper.DEFAULT;
    private final r tracer = OpenCensusUtils.getTracer();
    private boolean responseReturnRawInputStream = false;

    static {
        String version = getVersion();
        VERSION = version;
        USER_AGENT_SUFFIX = e.r("Google-HTTP-Java-Client/", version, " (gzip)");
    }

    public HttpRequest(HttpTransport httpTransport, String str) {
        this.transport = httpTransport;
        setRequestMethod(str);
    }

    private static void addSpanAttribute(i iVar, String str, String str2) {
        if (str2 != null) {
            ((d) iVar).getClass();
            if (str == null) {
                throw new NullPointerException("key");
            }
        }
    }

    private static String getVersion() {
        String property = "unknown-version";
        try {
            InputStream resourceAsStream = HttpRequest.class.getResourceAsStream("/google-http-client.properties");
            if (resourceAsStream != null) {
                try {
                    Properties properties = new Properties();
                    properties.load(resourceAsStream);
                    property = properties.getProperty("google-http-client.version");
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        try {
                            resourceAsStream.close();
                        } catch (Throwable th4) {
                            th2.addSuppressed(th4);
                        }
                        throw th3;
                    }
                }
            }
            if (resourceAsStream != null) {
                resourceAsStream.close();
            }
        } catch (IOException unused) {
        }
        return property;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x0293 A[Catch: all -> 0x02b4, IOException -> 0x02b7, TRY_LEAVE, TryCatch #0 {IOException -> 0x02b7, blocks: (B:100:0x028d, B:102:0x0293, B:106:0x02aa, B:108:0x02b0, B:109:0x02b3), top: B:190:0x028d, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:132:0x02f0 A[Catch: all -> 0x0334, TryCatch #1 {all -> 0x0334, blocks: (B:130:0x02ea, B:132:0x02f0, B:134:0x02f4, B:137:0x02fc, B:141:0x030d, B:143:0x0311, B:145:0x031b, B:148:0x0327, B:152:0x0330), top: B:192:0x02ea }] */
    /* JADX WARN: Code duplicated, block: B:134:0x02f4 A[Catch: all -> 0x0334, TryCatch #1 {all -> 0x0334, blocks: (B:130:0x02ea, B:132:0x02f0, B:134:0x02f4, B:137:0x02fc, B:141:0x030d, B:143:0x0311, B:145:0x031b, B:148:0x0327, B:152:0x0330), top: B:192:0x02ea }] */
    /* JADX WARN: Code duplicated, block: B:135:0x02f9  */
    /* JADX WARN: Code duplicated, block: B:137:0x02fc A[Catch: all -> 0x0334, TryCatch #1 {all -> 0x0334, blocks: (B:130:0x02ea, B:132:0x02f0, B:134:0x02f4, B:137:0x02fc, B:141:0x030d, B:143:0x0311, B:145:0x031b, B:148:0x0327, B:152:0x0330), top: B:192:0x02ea }] */
    /* JADX WARN: Code duplicated, block: B:139:0x030a  */
    /* JADX WARN: Code duplicated, block: B:140:0x030b  */
    /* JADX WARN: Code duplicated, block: B:152:0x0330 A[Catch: all -> 0x0334, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0334, blocks: (B:130:0x02ea, B:132:0x02f0, B:134:0x02f4, B:137:0x02fc, B:141:0x030d, B:143:0x0311, B:145:0x031b, B:148:0x0327, B:152:0x0330), top: B:192:0x02ea }] */
    /* JADX WARN: Code duplicated, block: B:157:0x0339 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:158:0x033b  */
    /* JADX WARN: Code duplicated, block: B:159:0x033d  */
    /* JADX WARN: Code duplicated, block: B:165:0x0346  */
    /* JADX WARN: Code duplicated, block: B:168:0x0354 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:169:0x0356  */
    /* JADX WARN: Code duplicated, block: B:171:0x035a  */
    /* JADX WARN: Code duplicated, block: B:183:0x0374  */
    /* JADX WARN: Code duplicated, block: B:184:0x0375  */
    /* JADX WARN: Code duplicated, block: B:186:0x037b A[LOOP:0: B:25:0x007b->B:186:0x037b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:192:0x02ea A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:196:0x0327 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:203:0x0343 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:0x0131  */
    /* JADX WARN: Code duplicated, block: B:49:0x0135  */
    /* JADX WARN: Code duplicated, block: B:50:0x0140  */
    /* JADX WARN: Code duplicated, block: B:53:0x0165  */
    /* JADX WARN: Code duplicated, block: B:58:0x0174  */
    /* JADX WARN: Code duplicated, block: B:61:0x0179  */
    /* JADX WARN: Code duplicated, block: B:63:0x0181  */
    /* JADX WARN: Code duplicated, block: B:64:0x018e  */
    /* JADX WARN: Code duplicated, block: B:67:0x0194  */
    /* JADX WARN: Code duplicated, block: B:68:0x019c  */
    /* JADX WARN: Code duplicated, block: B:70:0x01ae  */
    /* JADX WARN: Code duplicated, block: B:72:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:74:0x01c6  */
    /* JADX WARN: Code duplicated, block: B:75:0x01d9  */
    /* JADX WARN: Code duplicated, block: B:77:0x01dd  */
    /* JADX WARN: Code duplicated, block: B:79:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:82:0x0205  */
    /* JADX WARN: Code duplicated, block: B:83:0x021c  */
    /* JADX WARN: Code duplicated, block: B:85:0x0222  */
    /* JADX WARN: Code duplicated, block: B:87:0x0234  */
    /* JADX WARN: Code duplicated, block: B:89:0x023c  */
    /* JADX WARN: Code duplicated, block: B:91:0x0245  */
    /* JADX WARN: Code duplicated, block: B:93:0x0258  */
    /* JADX WARN: Code duplicated, block: B:98:0x026a  */
    /* JADX WARN: Instruction removed from duplicated block: B:74:0x01c6, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:79:0x01ed, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:82:0x0205, please report this as an issue */
    public HttpResponse execute() throws IOException {
        StringBuilder sbO;
        StringBuilder sb2;
        String userAgent;
        HttpContent httpContent;
        int i6;
        d dVar;
        StreamingContent streamingContent;
        boolean z2;
        boolean z3;
        im.e eVar;
        HttpResponse httpResponse;
        IOException iOException;
        Integer numValueOf;
        HttpIOExceptionHandler httpIOExceptionHandler;
        HttpUnsuccessfulResponseHandler httpUnsuccessfulResponseHandler;
        boolean zHandleResponse;
        boolean z9;
        BackOffPolicy backOffPolicy;
        long nextBackOffMillis;
        int i10;
        HttpResponseInterceptor httpResponseInterceptor;
        boolean z10;
        LowLevelHttpResponse lowLevelHttpResponseExecute;
        String type;
        StreamingContent loggingStreamingContent;
        HttpEncoding httpEncoding;
        String name;
        StreamingContent httpEncodingStreamingContent;
        long length;
        String strConcat;
        String strConcat2;
        HttpRequest httpRequest = this;
        String str = ParserConstants.ATTR_OPTIONS;
        Preconditions.checkArgument(httpRequest.numRetries >= 0);
        int i11 = httpRequest.numRetries;
        BackOffPolicy backOffPolicy2 = httpRequest.backOffPolicy;
        if (backOffPolicy2 != null) {
            backOffPolicy2.reset();
        }
        Preconditions.checkNotNull(httpRequest.requestMethod);
        Preconditions.checkNotNull(httpRequest.url);
        r rVar = httpRequest.tracer;
        String str2 = OpenCensusUtils.SPAN_NAME_HTTP_REQUEST_EXECUTE;
        rVar.getClass();
        Logger logger = c.f12562c;
        ((h) a.f12561a).getClass();
        c cVar = (c) h.f12574b.get();
        c cVar2 = c.f12563d;
        if (cVar == null) {
            cVar = cVar2;
        }
        if (cVar != null) {
            cVar2 = cVar;
        }
        zh.a aVar = lm.a.f17315a;
        uh.a.i(cVar2, "context");
        zh.a aVar2 = lm.a.f17315a;
        aVar2.getClass();
        g gVar = (g) cVar2.f12564a.f21244h;
        Object objA = gVar == null ? null : gVar.a(aVar2.hashCode(), 0, aVar2);
        if (objA == null) {
            objA = aVar2.f26392i;
        }
        if (((i) objA) == null) {
            d dVar2 = d.f14593c;
        }
        uh.a.i(str2, FlagManager.EXTRA_NAME);
        OpenCensusUtils.isRecordEvent();
        d dVar3 = d.f14593c;
        HttpResponse httpResponse2 = null;
        int i12 = i11;
        boolean z11 = false;
        while (true) {
            String str3 = "retry #" + (httpRequest.numRetries - i12);
            dVar3.getClass();
            uh.a.i(str3, WeatherData.DESCRIPTION_KEY);
            uh.a.i(i.f14602b, "attributes");
            if (httpResponse2 != null) {
                httpResponse2.ignore();
            }
            HttpExecuteInterceptor httpExecuteInterceptor = httpRequest.executeInterceptor;
            if (httpExecuteInterceptor != null) {
                httpExecuteInterceptor.intercept(httpRequest);
            }
            String strBuild = httpRequest.url.build();
            addSpanAttribute(dVar3, "http.method", httpRequest.requestMethod);
            addSpanAttribute(dVar3, "http.host", httpRequest.url.getHost());
            addSpanAttribute(dVar3, "http.path", httpRequest.url.getRawPath());
            addSpanAttribute(dVar3, "http.url", strBuild);
            LowLevelHttpRequest lowLevelHttpRequestBuildRequest = httpRequest.transport.buildRequest(httpRequest.requestMethod, strBuild);
            Logger logger2 = HttpTransport.LOGGER;
            boolean z12 = (httpRequest.loggingEnabled && logger2.isLoggable(Level.CONFIG)) ? true : z11;
            try {
                try {
                    try {
                        if (z12) {
                            sbO = com.honeyspace.ui.common.parser.a.o("-------------- REQUEST  --------------");
                            String str4 = StringUtils.LINE_SEPARATOR;
                            sbO.append(str4);
                            sbO.append(httpRequest.requestMethod);
                            sbO.append(' ');
                            sbO.append(strBuild);
                            sbO.append(str4);
                            if (httpRequest.curlLoggingEnabled) {
                                sb2 = new StringBuilder("curl -v --compressed");
                                if (!httpRequest.requestMethod.equals(HttpMethods.GET)) {
                                    sb2.append(" -X ");
                                    sb2.append(httpRequest.requestMethod);
                                }
                            }
                            userAgent = httpRequest.headers.getUserAgent();
                            if (!httpRequest.suppressUserAgentSuffix) {
                                if (userAgent == null) {
                                    HttpHeaders httpHeaders = httpRequest.headers;
                                    String str5 = USER_AGENT_SUFFIX;
                                    httpHeaders.setUserAgent(str5);
                                    addSpanAttribute(dVar3, "http.user_agent", str5);
                                } else {
                                    StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q(userAgent, " ");
                                    sbQ.append(USER_AGENT_SUFFIX);
                                    String string = sbQ.toString();
                                    httpRequest.headers.setUserAgent(string);
                                    addSpanAttribute(dVar3, "http.user_agent", string);
                                }
                            }
                            OpenCensusUtils.propagateTracingContext(dVar3, httpRequest.headers);
                            HttpHeaders.serializeHeaders(httpRequest.headers, sbO, sb2, logger2, lowLevelHttpRequestBuildRequest);
                            if (!httpRequest.suppressUserAgentSuffix) {
                                httpRequest.headers.setUserAgent(userAgent);
                            }
                            httpContent = httpRequest.content;
                            if (httpContent != null || httpContent.retrySupported()) {
                                z11 = true;
                            }
                            if (httpContent != null) {
                                type = httpRequest.content.getType();
                                if (z12) {
                                    loggingStreamingContent = new LoggingStreamingContent(httpContent, logger2, Level.CONFIG, httpRequest.contentLoggingLimit);
                                } else {
                                    loggingStreamingContent = httpContent;
                                }
                                httpEncoding = httpRequest.encoding;
                                if (httpEncoding == null) {
                                    length = httpRequest.content.getLength();
                                    name = null;
                                    httpEncodingStreamingContent = loggingStreamingContent;
                                } else {
                                    name = httpEncoding.getName();
                                    httpEncodingStreamingContent = new HttpEncodingStreamingContent(loggingStreamingContent, httpRequest.encoding);
                                    length = -1;
                                }
                                if (z12) {
                                    dVar = dVar3;
                                    if (type != null) {
                                        strConcat2 = "Content-Type: ".concat(type);
                                        sbO.append(strConcat2);
                                        i6 = i12;
                                        sbO.append(StringUtils.LINE_SEPARATOR);
                                        if (sb2 != null) {
                                            sb2.append(" -H '" + strConcat2 + "'");
                                        }
                                    } else {
                                        i6 = i12;
                                    }
                                    if (name != null) {
                                        strConcat = "Content-Encoding: ".concat(name);
                                        sbO.append(strConcat);
                                        sbO.append(StringUtils.LINE_SEPARATOR);
                                        if (sb2 != null) {
                                            sb2.append(" -H '" + strConcat + "'");
                                        }
                                    }
                                    if (length >= 0) {
                                        sbO.append("Content-Length: " + length);
                                        sbO.append(StringUtils.LINE_SEPARATOR);
                                    }
                                } else {
                                    i6 = i12;
                                    dVar = dVar3;
                                }
                                if (sb2 != null) {
                                    sb2.append(" -d '@-'");
                                }
                                lowLevelHttpRequestBuildRequest.setContentType(type);
                                lowLevelHttpRequestBuildRequest.setContentEncoding(name);
                                lowLevelHttpRequestBuildRequest.setContentLength(length);
                                lowLevelHttpRequestBuildRequest.setStreamingContent(httpEncodingStreamingContent);
                                streamingContent = httpEncodingStreamingContent;
                            } else {
                                str = str;
                                i6 = i12;
                                dVar = dVar3;
                                streamingContent = httpContent;
                            }
                            if (z12) {
                                logger2.config(sbO.toString());
                                if (sb2 != null) {
                                    sb2.append(" -- '");
                                    sb2.append(strBuild.replaceAll("'", "'\"'\"'"));
                                    sb2.append("'");
                                    if (streamingContent != null) {
                                        sb2.append(" << $$$");
                                    }
                                    logger2.config(sb2.toString());
                                }
                            }
                            if (z11 || i6 <= 0) {
                                z2 = false;
                            } else {
                                z2 = true;
                            }
                            z3 = z2;
                            lowLevelHttpRequestBuildRequest.setTimeout(this.connectTimeout, this.readTimeout);
                            lowLevelHttpRequestBuildRequest.setWriteTimeout(this.writeTimeout);
                            this.tracer.getClass();
                            dVar3 = dVar;
                            eVar = new im.e(dVar3);
                            OpenCensusUtils.recordSentMessageEvent(dVar3, lowLevelHttpRequestBuildRequest.getContentLength());
                            lowLevelHttpResponseExecute = lowLevelHttpRequestBuildRequest.execute();
                            if (lowLevelHttpResponseExecute != null) {
                                OpenCensusUtils.recordReceivedMessageEvent(dVar3, lowLevelHttpResponseExecute.getContentLength());
                            }
                            HttpResponse httpResponse3 = new HttpResponse(this, lowLevelHttpResponseExecute);
                            eVar.close();
                            iOException = null;
                            httpResponse = httpResponse3;
                            numValueOf = null;
                            if (httpResponse == null) {
                                try {
                                    if (httpResponse.isSuccessStatusCode()) {
                                        if (httpResponse == null) {
                                            z10 = true;
                                        } else {
                                            z10 = false;
                                        }
                                        z9 = z3 & z10;
                                    } else {
                                        httpUnsuccessfulResponseHandler = this.unsuccessfulResponseHandler;
                                        if (httpUnsuccessfulResponseHandler != null) {
                                            zHandleResponse = httpUnsuccessfulResponseHandler.handleResponse(this, httpResponse, z3);
                                        } else {
                                            zHandleResponse = false;
                                        }
                                        if (!zHandleResponse) {
                                            if (!handleRedirect(httpResponse.getStatusCode(), httpResponse.getHeaders())) {
                                                if (z3 && (backOffPolicy = this.backOffPolicy) != null && backOffPolicy.isBackOffRequired(httpResponse.getStatusCode())) {
                                                    nextBackOffMillis = this.backOffPolicy.getNextBackOffMillis();
                                                    if (nextBackOffMillis != -1) {
                                                        try {
                                                            this.sleeper.sleep(nextBackOffMillis);
                                                        } catch (InterruptedException unused) {
                                                        }
                                                    }
                                                }
                                            }
                                            zHandleResponse = true;
                                        }
                                        z9 = z3 & zHandleResponse;
                                        if (z9) {
                                            httpResponse.ignore();
                                        }
                                    }
                                } catch (Throwable th2) {
                                    httpResponse.disconnect();
                                    throw th2;
                                }
                            } else {
                                if (httpResponse == null) {
                                    z10 = true;
                                } else {
                                    z10 = false;
                                }
                                z9 = z3 & z10;
                            }
                            i10 = i6 - 1;
                            if (!z9) {
                                if (httpResponse != null) {
                                    numValueOf = Integer.valueOf(httpResponse.getStatusCode());
                                }
                                if (OpenCensusUtils.getEndSpanOptions(numValueOf) != null) {
                                    throw new NullPointerException(str);
                                }
                                if (httpResponse != null) {
                                    throw iOException;
                                }
                                httpResponseInterceptor = this.responseInterceptor;
                                if (httpResponseInterceptor != null) {
                                    httpResponseInterceptor.interceptResponse(httpResponse);
                                }
                                if (this.throwExceptionOnExecuteError || httpResponse.isSuccessStatusCode()) {
                                    return httpResponse;
                                }
                                try {
                                    throw new HttpResponseException(httpResponse);
                                } catch (Throwable th3) {
                                    httpResponse.disconnect();
                                    throw th3;
                                }
                            }
                            z11 = false;
                            httpRequest = this;
                            str = str;
                            httpResponse2 = httpResponse;
                            i12 = i10;
                        } else {
                            sbO = null;
                        }
                        HttpResponse httpResponse4 = new HttpResponse(this, lowLevelHttpResponseExecute);
                        eVar.close();
                        iOException = null;
                        httpResponse = httpResponse4;
                        numValueOf = null;
                        if (httpResponse == null) {
                            if (httpResponse == null) {
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            z9 = z3 & z10;
                        } else if (httpResponse.isSuccessStatusCode()) {
                            httpUnsuccessfulResponseHandler = this.unsuccessfulResponseHandler;
                            if (httpUnsuccessfulResponseHandler != null) {
                                zHandleResponse = httpUnsuccessfulResponseHandler.handleResponse(this, httpResponse, z3);
                            } else {
                                zHandleResponse = false;
                            }
                            if (!zHandleResponse) {
                                if (!handleRedirect(httpResponse.getStatusCode(), httpResponse.getHeaders())) {
                                    if (z3) {
                                        nextBackOffMillis = this.backOffPolicy.getNextBackOffMillis();
                                        if (nextBackOffMillis != -1) {
                                            this.sleeper.sleep(nextBackOffMillis);
                                        }
                                    }
                                }
                                zHandleResponse = true;
                            }
                            z9 = z3 & zHandleResponse;
                            if (z9) {
                                httpResponse.ignore();
                            }
                        } else {
                            if (httpResponse == null) {
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            z9 = z3 & z10;
                        }
                        i10 = i6 - 1;
                        if (!z9) {
                            if (httpResponse != null) {
                                numValueOf = Integer.valueOf(httpResponse.getStatusCode());
                            }
                            if (OpenCensusUtils.getEndSpanOptions(numValueOf) != null) {
                                throw new NullPointerException(str);
                            }
                            if (httpResponse != null) {
                                throw iOException;
                            }
                            httpResponseInterceptor = this.responseInterceptor;
                            if (httpResponseInterceptor != null) {
                                httpResponseInterceptor.interceptResponse(httpResponse);
                            }
                            if (this.throwExceptionOnExecuteError) {
                            }
                            return httpResponse;
                        }
                        z11 = false;
                        httpRequest = this;
                        str = str;
                        httpResponse2 = httpResponse;
                        i12 = i10;
                    } catch (Throwable th4) {
                        InputStream content = lowLevelHttpResponseExecute.getContent();
                        if (content != null) {
                            content.close();
                        }
                        throw th4;
                    }
                    lowLevelHttpResponseExecute = lowLevelHttpRequestBuildRequest.execute();
                    if (lowLevelHttpResponseExecute != null) {
                        OpenCensusUtils.recordReceivedMessageEvent(dVar3, lowLevelHttpResponseExecute.getContentLength());
                    }
                } catch (IOException e3) {
                    if (!this.retryOnExecuteIOException && ((httpIOExceptionHandler = this.ioExceptionHandler) == null || !httpIOExceptionHandler.handleIOException(this, z3))) {
                        if (OpenCensusUtils.getEndSpanOptions(null) != null) {
                            throw e3;
                        }
                        throw new NullPointerException(str);
                    }
                    httpResponse = null;
                    if (z12) {
                        logger2.log(Level.WARNING, "exception thrown while executing request", (Throwable) e3);
                    }
                    eVar.close();
                    iOException = e3;
                    numValueOf = null;
                }
            } catch (Throwable th5) {
                eVar.close();
                throw th5;
            }
            sb2 = null;
            userAgent = httpRequest.headers.getUserAgent();
            if (!httpRequest.suppressUserAgentSuffix) {
                if (userAgent == null) {
                    HttpHeaders httpHeaders2 = httpRequest.headers;
                    String str6 = USER_AGENT_SUFFIX;
                    httpHeaders2.setUserAgent(str6);
                    addSpanAttribute(dVar3, "http.user_agent", str6);
                } else {
                    StringBuilder sbQ2 = com.honeyspace.ui.common.parser.a.q(userAgent, " ");
                    sbQ2.append(USER_AGENT_SUFFIX);
                    String string2 = sbQ2.toString();
                    httpRequest.headers.setUserAgent(string2);
                    addSpanAttribute(dVar3, "http.user_agent", string2);
                }
            }
            OpenCensusUtils.propagateTracingContext(dVar3, httpRequest.headers);
            HttpHeaders.serializeHeaders(httpRequest.headers, sbO, sb2, logger2, lowLevelHttpRequestBuildRequest);
            if (!httpRequest.suppressUserAgentSuffix) {
                httpRequest.headers.setUserAgent(userAgent);
            }
            httpContent = httpRequest.content;
            if (httpContent != null) {
                z11 = true;
            } else {
                z11 = true;
            }
            if (httpContent != null) {
                type = httpRequest.content.getType();
                if (z12) {
                    loggingStreamingContent = new LoggingStreamingContent(httpContent, logger2, Level.CONFIG, httpRequest.contentLoggingLimit);
                } else {
                    loggingStreamingContent = httpContent;
                }
                httpEncoding = httpRequest.encoding;
                if (httpEncoding == null) {
                    length = httpRequest.content.getLength();
                    name = null;
                    httpEncodingStreamingContent = loggingStreamingContent;
                } else {
                    name = httpEncoding.getName();
                    httpEncodingStreamingContent = new HttpEncodingStreamingContent(loggingStreamingContent, httpRequest.encoding);
                    length = -1;
                }
                if (z12) {
                    dVar = dVar3;
                    if (type != null) {
                        strConcat2 = "Content-Type: ".concat(type);
                        sbO.append(strConcat2);
                        i6 = i12;
                        sbO.append(StringUtils.LINE_SEPARATOR);
                        if (sb2 != null) {
                            sb2.append(" -H '" + strConcat2 + "'");
                        }
                    } else {
                        i6 = i12;
                    }
                    if (name != null) {
                        strConcat = "Content-Encoding: ".concat(name);
                        sbO.append(strConcat);
                        sbO.append(StringUtils.LINE_SEPARATOR);
                        if (sb2 != null) {
                            sb2.append(" -H '" + strConcat + "'");
                        }
                    }
                    if (length >= 0) {
                        sbO.append("Content-Length: " + length);
                        sbO.append(StringUtils.LINE_SEPARATOR);
                    }
                } else {
                    i6 = i12;
                    dVar = dVar3;
                }
                if (sb2 != null) {
                    sb2.append(" -d '@-'");
                }
                lowLevelHttpRequestBuildRequest.setContentType(type);
                lowLevelHttpRequestBuildRequest.setContentEncoding(name);
                lowLevelHttpRequestBuildRequest.setContentLength(length);
                lowLevelHttpRequestBuildRequest.setStreamingContent(httpEncodingStreamingContent);
                streamingContent = httpEncodingStreamingContent;
            } else {
                str = str;
                i6 = i12;
                dVar = dVar3;
                streamingContent = httpContent;
            }
            if (z12) {
                logger2.config(sbO.toString());
                if (sb2 != null) {
                    sb2.append(" -- '");
                    sb2.append(strBuild.replaceAll("'", "'\"'\"'"));
                    sb2.append("'");
                    if (streamingContent != null) {
                        sb2.append(" << $$$");
                    }
                    logger2.config(sb2.toString());
                }
            }
            if (z11) {
                z2 = false;
            } else {
                z2 = false;
            }
            z3 = z2;
            lowLevelHttpRequestBuildRequest.setTimeout(this.connectTimeout, this.readTimeout);
            lowLevelHttpRequestBuildRequest.setWriteTimeout(this.writeTimeout);
            this.tracer.getClass();
            dVar3 = dVar;
            eVar = new im.e(dVar3);
            OpenCensusUtils.recordSentMessageEvent(dVar3, lowLevelHttpRequestBuildRequest.getContentLength());
        }
    }

    public Future<HttpResponse> executeAsync() {
        return executeAsync(Executors.newFixedThreadPool(1, new b(Executors.defaultThreadFactory(), null, null, Boolean.TRUE, null, null)));
    }

    @Deprecated
    public BackOffPolicy getBackOffPolicy() {
        return this.backOffPolicy;
    }

    public int getConnectTimeout() {
        return this.connectTimeout;
    }

    public HttpContent getContent() {
        return this.content;
    }

    public int getContentLoggingLimit() {
        return this.contentLoggingLimit;
    }

    public HttpEncoding getEncoding() {
        return this.encoding;
    }

    public boolean getFollowRedirects() {
        return this.followRedirects;
    }

    public HttpHeaders getHeaders() {
        return this.headers;
    }

    public HttpIOExceptionHandler getIOExceptionHandler() {
        return this.ioExceptionHandler;
    }

    public HttpExecuteInterceptor getInterceptor() {
        return this.executeInterceptor;
    }

    public int getNumberOfRetries() {
        return this.numRetries;
    }

    public final ObjectParser getParser() {
        return this.objectParser;
    }

    public int getReadTimeout() {
        return this.readTimeout;
    }

    public String getRequestMethod() {
        return this.requestMethod;
    }

    public HttpHeaders getResponseHeaders() {
        return this.responseHeaders;
    }

    public HttpResponseInterceptor getResponseInterceptor() {
        return this.responseInterceptor;
    }

    public boolean getResponseReturnRawInputStream() {
        return this.responseReturnRawInputStream;
    }

    @Deprecated
    public boolean getRetryOnExecuteIOException() {
        return this.retryOnExecuteIOException;
    }

    public Sleeper getSleeper() {
        return this.sleeper;
    }

    public boolean getSuppressUserAgentSuffix() {
        return this.suppressUserAgentSuffix;
    }

    public boolean getThrowExceptionOnExecuteError() {
        return this.throwExceptionOnExecuteError;
    }

    public HttpTransport getTransport() {
        return this.transport;
    }

    public HttpUnsuccessfulResponseHandler getUnsuccessfulResponseHandler() {
        return this.unsuccessfulResponseHandler;
    }

    public GenericUrl getUrl() {
        return this.url;
    }

    public boolean getUseRawRedirectUrls() {
        return this.useRawRedirectUrls;
    }

    public int getWriteTimeout() {
        return this.writeTimeout;
    }

    public boolean handleRedirect(int i6, HttpHeaders httpHeaders) {
        String location = httpHeaders.getLocation();
        if (!getFollowRedirects() || !HttpStatusCodes.isRedirect(i6) || location == null) {
            return false;
        }
        setUrl(new GenericUrl(this.url.toURL(location), this.useRawRedirectUrls));
        if (i6 == 303) {
            setRequestMethod(HttpMethods.GET);
            setContent(null);
        }
        this.headers.setAuthorization((String) null);
        this.headers.setIfMatch(null);
        this.headers.setIfNoneMatch(null);
        this.headers.setIfModifiedSince(null);
        this.headers.setIfUnmodifiedSince(null);
        this.headers.setIfRange(null);
        return true;
    }

    public boolean isCurlLoggingEnabled() {
        return this.curlLoggingEnabled;
    }

    public boolean isLoggingEnabled() {
        return this.loggingEnabled;
    }

    @Deprecated
    public HttpRequest setBackOffPolicy(BackOffPolicy backOffPolicy) {
        this.backOffPolicy = backOffPolicy;
        return this;
    }

    public HttpRequest setConnectTimeout(int i6) {
        Preconditions.checkArgument(i6 >= 0);
        this.connectTimeout = i6;
        return this;
    }

    public HttpRequest setContent(HttpContent httpContent) {
        this.content = httpContent;
        return this;
    }

    public HttpRequest setContentLoggingLimit(int i6) {
        Preconditions.checkArgument(i6 >= 0, "The content logging limit must be non-negative.");
        this.contentLoggingLimit = i6;
        return this;
    }

    public HttpRequest setCurlLoggingEnabled(boolean z2) {
        this.curlLoggingEnabled = z2;
        return this;
    }

    public HttpRequest setEncoding(HttpEncoding httpEncoding) {
        this.encoding = httpEncoding;
        return this;
    }

    public HttpRequest setFollowRedirects(boolean z2) {
        this.followRedirects = z2;
        return this;
    }

    public HttpRequest setHeaders(HttpHeaders httpHeaders) {
        this.headers = (HttpHeaders) Preconditions.checkNotNull(httpHeaders);
        return this;
    }

    public HttpRequest setIOExceptionHandler(HttpIOExceptionHandler httpIOExceptionHandler) {
        this.ioExceptionHandler = httpIOExceptionHandler;
        return this;
    }

    public HttpRequest setInterceptor(HttpExecuteInterceptor httpExecuteInterceptor) {
        this.executeInterceptor = httpExecuteInterceptor;
        return this;
    }

    public HttpRequest setLoggingEnabled(boolean z2) {
        this.loggingEnabled = z2;
        return this;
    }

    public HttpRequest setNumberOfRetries(int i6) {
        Preconditions.checkArgument(i6 >= 0);
        this.numRetries = i6;
        return this;
    }

    public HttpRequest setParser(ObjectParser objectParser) {
        this.objectParser = objectParser;
        return this;
    }

    public HttpRequest setReadTimeout(int i6) {
        Preconditions.checkArgument(i6 >= 0);
        this.readTimeout = i6;
        return this;
    }

    public HttpRequest setRequestMethod(String str) {
        Preconditions.checkArgument(str == null || HttpMediaType.matchesToken(str));
        this.requestMethod = str;
        return this;
    }

    public HttpRequest setResponseHeaders(HttpHeaders httpHeaders) {
        this.responseHeaders = (HttpHeaders) Preconditions.checkNotNull(httpHeaders);
        return this;
    }

    public HttpRequest setResponseInterceptor(HttpResponseInterceptor httpResponseInterceptor) {
        this.responseInterceptor = httpResponseInterceptor;
        return this;
    }

    public HttpRequest setResponseReturnRawInputStream(boolean z2) {
        this.responseReturnRawInputStream = z2;
        return this;
    }

    @Deprecated
    public HttpRequest setRetryOnExecuteIOException(boolean z2) {
        this.retryOnExecuteIOException = z2;
        return this;
    }

    public HttpRequest setSleeper(Sleeper sleeper) {
        this.sleeper = (Sleeper) Preconditions.checkNotNull(sleeper);
        return this;
    }

    public HttpRequest setSuppressUserAgentSuffix(boolean z2) {
        this.suppressUserAgentSuffix = z2;
        return this;
    }

    public HttpRequest setThrowExceptionOnExecuteError(boolean z2) {
        this.throwExceptionOnExecuteError = z2;
        return this;
    }

    public HttpRequest setUnsuccessfulResponseHandler(HttpUnsuccessfulResponseHandler httpUnsuccessfulResponseHandler) {
        this.unsuccessfulResponseHandler = httpUnsuccessfulResponseHandler;
        return this;
    }

    public HttpRequest setUrl(GenericUrl genericUrl) {
        this.url = (GenericUrl) Preconditions.checkNotNull(genericUrl);
        return this;
    }

    public HttpRequest setUseRawRedirectUrls(boolean z2) {
        this.useRawRedirectUrls = z2;
        return this;
    }

    public HttpRequest setWriteTimeout(int i6) {
        Preconditions.checkArgument(i6 >= 0);
        this.writeTimeout = i6;
        return this;
    }

    public Future<HttpResponse> executeAsync(Executor executor) {
        FutureTask futureTask = new FutureTask(new Callable<HttpResponse>() { // from class: com.google.api.client.http.HttpRequest.1
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // java.util.concurrent.Callable
            public HttpResponse call() {
                return HttpRequest.this.execute();
            }
        });
        executor.execute(futureTask);
        return futureTask;
    }
}
