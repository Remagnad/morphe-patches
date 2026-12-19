package com.google.gson;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public abstract class t {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final r f5800e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ t[] f5801h;

    static {
        r rVar = new r();
        f5800e = rVar;
        f5801h = new t[]{rVar, new t() { // from class: com.google.gson.s
        }};
    }

    public t(String str, int i6) {
        super(str, i6);
    }

    public static t valueOf(String str) {
        return (t) Enum.valueOf(t.class, str);
    }

    public static t[] values() {
        return (t[]) f5801h.clone();
    }
}
