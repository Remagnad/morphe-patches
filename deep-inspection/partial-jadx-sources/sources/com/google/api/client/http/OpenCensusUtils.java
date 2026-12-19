package com.google.api.client.http;

import com.google.api.client.util.Preconditions;
import com.honeyspace.common.log.SALogging;
import im.d;
import im.f;
import im.g;
import im.i;
import im.r;
import im.t;
import java.util.concurrent.atomic.AtomicLong;
import java.util.logging.Level;
import java.util.logging.Logger;
import km.a;
import km.b;
import q7.d0;
import q7.m;
import q7.o;
import w8.h0;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public class OpenCensusUtils {
    private static final AtomicLong idGenerator;
    private static volatile boolean isRecordEvent;
    static volatile b propagationTextFormat;
    static volatile a propagationTextFormatSetter;
    private static final r tracer;
    private static final Logger logger = Logger.getLogger(OpenCensusUtils.class.getName());
    public static final String SPAN_NAME_HTTP_REQUEST_EXECUTE = "Sent." + HttpRequest.class.getName() + ".execute";

    static {
        t.f14642b.getClass();
        tracer = r.f14639a;
        idGenerator = new AtomicLong();
        isRecordEvent = true;
        propagationTextFormat = null;
        propagationTextFormatSetter = null;
        try {
            propagationTextFormat = new hm.a();
            propagationTextFormatSetter = new a() { // from class: com.google.api.client.http.OpenCensusUtils.1
                @Override // km.a
                public void put(HttpHeaders httpHeaders, String str, String str2) {
                    httpHeaders.set(str, (Object) str2);
                }
            };
        } catch (Exception e3) {
            logger.log(Level.WARNING, "Cannot initialize default OpenCensus HTTP propagation text format.", (Throwable) e3);
        }
        try {
            s sVar = (s) t.f14642b.f14635a.f24683h;
            String str = SPAN_NAME_HTTP_REQUEST_EXECUTE;
            m mVar = o.f20761h;
            Object[] objArr = {str};
            if (str == null) {
                throw new NullPointerException("at index 0");
            }
            sVar.Z(new d0(1, objArr));
        } catch (Exception e10) {
            logger.log(Level.WARNING, "Cannot register default OpenCensus span names for collection.", (Throwable) e10);
        }
    }

    private OpenCensusUtils() {
    }

    public static f getEndSpanOptions(Integer num) {
        im.a aVar = f.f14597a;
        zh.a aVar2 = new zh.a(9);
        aVar2.f26391h = Boolean.FALSE;
        if (num == null) {
            aVar2.f26392i = im.m.f14626e;
        } else if (HttpStatusCodes.isSuccess(num.intValue())) {
            aVar2.f26392i = im.m.f14625d;
        } else {
            int iIntValue = num.intValue();
            if (iIntValue == 400) {
                aVar2.f26392i = im.m.f14627f;
            } else if (iIntValue == 401) {
                aVar2.f26392i = im.m.f14630i;
            } else if (iIntValue == 403) {
                aVar2.f26392i = im.m.f14629h;
            } else if (iIntValue == 404) {
                aVar2.f26392i = im.m.f14628g;
            } else if (iIntValue == 412) {
                aVar2.f26392i = im.m.f14631j;
            } else if (iIntValue != 500) {
                aVar2.f26392i = im.m.f14626e;
            } else {
                aVar2.f26392i = im.m.f14632k;
            }
        }
        return aVar2.d();
    }

    public static r getTracer() {
        return tracer;
    }

    public static boolean isRecordEvent() {
        return isRecordEvent;
    }

    public static void propagateTracingContext(i iVar, HttpHeaders httpHeaders) {
        Preconditions.checkArgument(iVar != null, "span should not be null.");
        Preconditions.checkArgument(httpHeaders != null, "headers should not be null.");
        if (propagationTextFormat == null || propagationTextFormatSetter == null || iVar.equals(d.f14593c)) {
            return;
        }
        propagationTextFormat.a(iVar.f14603a, httpHeaders, propagationTextFormatSetter);
    }

    public static void recordMessageEvent(i iVar, long j10, g gVar) {
        Preconditions.checkArgument(iVar != null, "span should not be null.");
        if (j10 < 0) {
            j10 = 0;
        }
        long andIncrement = idGenerator.getAndIncrement();
        h0 h0Var = new h0(23);
        if (gVar == null) {
            throw new NullPointerException(SALogging.Constants.Detail.KEY_TYPE);
        }
        h0Var.f24860a = gVar;
        h0Var.f24861b = Long.valueOf(andIncrement);
        h0Var.f24862c = 0L;
        h0Var.f24863d = 0L;
        h0Var.f24862c = Long.valueOf(j10);
        String strJ = ((g) h0Var.f24860a) == null ? " type" : "";
        if (((Long) h0Var.f24861b) == null) {
            strJ = strJ.concat(" messageId");
        }
        if (((Long) h0Var.f24862c) == null) {
            strJ = com.honeyspace.ui.common.parser.a.j(strJ, " uncompressedMessageSize");
        }
        if (((Long) h0Var.f24863d) == null) {
            strJ = com.honeyspace.ui.common.parser.a.j(strJ, " compressedMessageSize");
        }
        if (!strJ.isEmpty()) {
            throw new IllegalStateException("Missing required properties:".concat(strJ));
        }
        ((Long) h0Var.f24861b).longValue();
        ((Long) h0Var.f24862c).longValue();
        ((Long) h0Var.f24863d).longValue();
        ((d) iVar).getClass();
    }

    public static void recordReceivedMessageEvent(i iVar, long j10) {
        recordMessageEvent(iVar, j10, g.RECEIVED);
    }

    public static void recordSentMessageEvent(i iVar, long j10) {
        recordMessageEvent(iVar, j10, g.SENT);
    }

    public static void setIsRecordEvent(boolean z2) {
        isRecordEvent = z2;
    }

    public static void setPropagationTextFormat(b bVar) {
        propagationTextFormat = bVar;
    }

    public static void setPropagationTextFormatSetter(a aVar) {
        propagationTextFormatSetter = aVar;
    }
}
