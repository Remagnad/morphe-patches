package p5;

import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final fe.g f19695a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final ThreadLocal f19696b;

    static {
        f19695a = ParserConstants.VALUE_TRUE.equals(System.getProperty("com.fasterxml.jackson.core.util.BufferRecyclers.trackReusableBuffers")) ? h.f19727a : null;
        f19696b = new ThreadLocal();
    }
}
