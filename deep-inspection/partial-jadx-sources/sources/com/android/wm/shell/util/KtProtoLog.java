package com.android.wm.shell.util;

import android.util.Log;
import f5.b;
import gi.k;
import java.util.Arrays;
import kotlin.jvm.internal.f;
import s4.IProtoLogGroup;

/* JADX INFO: loaded from: classes.dex */
public final class KtProtoLog {
    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final void d(IProtoLogGroup iProtoLogGroup, String str, Object... objArr) {
            k.m(iProtoLogGroup, "group");
            k.m(str, "messageString");
            k.m(objArr, "args");
            if (b.a(iProtoLogGroup)) {
                Object[] objArrCopyOf = Arrays.copyOf(objArr, objArr.length);
                String str2 = String.format(str, Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
                k.l(str2, "format(format, *args)");
                Log.d(((f5.a) iProtoLogGroup).f10336h, str2);
            }
        }

        public final void e(IProtoLogGroup iProtoLogGroup, String str, Object... objArr) {
            k.m(iProtoLogGroup, "group");
            k.m(str, "messageString");
            k.m(objArr, "args");
            if (b.a(iProtoLogGroup)) {
                Object[] objArrCopyOf = Arrays.copyOf(objArr, objArr.length);
                String str2 = String.format(str, Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
                k.l(str2, "format(format, *args)");
                Log.e(((f5.a) iProtoLogGroup).f10336h, str2);
            }
        }

        public final void i(IProtoLogGroup iProtoLogGroup, String str, Object... objArr) {
            k.m(iProtoLogGroup, "group");
            k.m(str, "messageString");
            k.m(objArr, "args");
            if (b.a(iProtoLogGroup)) {
                Object[] objArrCopyOf = Arrays.copyOf(objArr, objArr.length);
                String str2 = String.format(str, Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
                k.l(str2, "format(format, *args)");
                Log.i(((f5.a) iProtoLogGroup).f10336h, str2);
            }
        }

        public final void v(IProtoLogGroup iProtoLogGroup, String str, Object... objArr) {
            k.m(iProtoLogGroup, "group");
            k.m(str, "messageString");
            k.m(objArr, "args");
            if (b.a(iProtoLogGroup)) {
                Object[] objArrCopyOf = Arrays.copyOf(objArr, objArr.length);
                String str2 = String.format(str, Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
                k.l(str2, "format(format, *args)");
                Log.v(((f5.a) iProtoLogGroup).f10336h, str2);
            }
        }

        public final void w(IProtoLogGroup iProtoLogGroup, String str, Object... objArr) {
            k.m(iProtoLogGroup, "group");
            k.m(str, "messageString");
            k.m(objArr, "args");
            if (b.a(iProtoLogGroup)) {
                Object[] objArrCopyOf = Arrays.copyOf(objArr, objArr.length);
                String str2 = String.format(str, Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
                k.l(str2, "format(format, *args)");
                Log.w(((f5.a) iProtoLogGroup).f10336h, str2);
            }
        }

        public final void wtf(IProtoLogGroup iProtoLogGroup, String str, Object... objArr) {
            k.m(iProtoLogGroup, "group");
            k.m(str, "messageString");
            k.m(objArr, "args");
            if (b.a(iProtoLogGroup)) {
                Object[] objArrCopyOf = Arrays.copyOf(objArr, objArr.length);
                String str2 = String.format(str, Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
                k.l(str2, "format(format, *args)");
                Log.wtf(((f5.a) iProtoLogGroup).f10336h, str2);
            }
        }
    }
}
