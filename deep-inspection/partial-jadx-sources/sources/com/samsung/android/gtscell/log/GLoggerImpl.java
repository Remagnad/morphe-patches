package com.samsung.android.gtscell.log;

import android.util.Log;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public class GLoggerImpl extends GLoggerBase {

    public final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[GLogger.Level.values().length];
            $EnumSwitchMapping$0 = iArr;
            iArr[GLogger.Level.ERROR.ordinal()] = 1;
            iArr[GLogger.Level.WARNING.ordinal()] = 2;
            iArr[GLogger.Level.INFO.ordinal()] = 3;
            iArr[GLogger.Level.DEBUG.ordinal()] = 4;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GLoggerImpl(GLogger.DebugLevel debugLevel, String str) {
        super(debugLevel, str);
        k.n(debugLevel, "debugLevel");
        k.n(str, "tag");
    }

    @Override // com.samsung.android.gtscell.log.GLoggerBase
    public void message(GLogger.Level level, String str, Throwable th2) {
        k.n(level, "level");
        k.n(str, "msg");
        int i6 = WhenMappings.$EnumSwitchMapping$0[level.ordinal()];
        if (i6 == 1) {
            Log.e("GTS_CELL", str, th2);
            return;
        }
        if (i6 == 2) {
            Log.w("GTS_CELL", str, th2);
        } else if (i6 == 3) {
            Log.i("GTS_CELL", str, th2);
        } else {
            if (i6 != 4) {
                return;
            }
            Log.d("GTS_CELL", str, th2);
        }
    }
}
