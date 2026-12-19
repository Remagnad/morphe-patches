package com.android.systemui.flags;

import gi.k;
import kotlin.jvm.internal.a;
import kotlin.jvm.internal.j;
import mm.n;
import org.json.JSONException;
import org.json.JSONObject;
import um.e;
import um.f;

/* JADX INFO: loaded from: classes.dex */
public final class IntFlagSerializer extends FlagSerializer<Integer> {
    public static final IntFlagSerializer INSTANCE = new IntFlagSerializer();

    /* JADX INFO: renamed from: com.android.systemui.flags.IntFlagSerializer$1, reason: invalid class name */
    public /* synthetic */ class AnonymousClass1 extends a implements f {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super("put(Ljava/lang/String;I)Lorg/json/JSONObject;");
        }

        @Override // um.f
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) throws JSONException {
            invoke((JSONObject) obj, (String) obj2, ((Number) obj3).intValue());
            return n.f17980a;
        }

        public final void invoke(JSONObject jSONObject, String str, int i6) throws JSONException {
            k.m(jSONObject, "p0");
            jSONObject.put(str, i6);
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.flags.IntFlagSerializer$2, reason: invalid class name */
    public /* synthetic */ class AnonymousClass2 extends j implements e {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(2, JSONObject.class, "getInt", "getInt(Ljava/lang/String;)I");
        }

        @Override // um.e
        public final Integer invoke(JSONObject jSONObject, String str) {
            k.m(jSONObject, "p0");
            return Integer.valueOf(jSONObject.getInt(str));
        }
    }

    private IntFlagSerializer() {
        super("int", AnonymousClass1.INSTANCE, AnonymousClass2.INSTANCE);
    }
}
