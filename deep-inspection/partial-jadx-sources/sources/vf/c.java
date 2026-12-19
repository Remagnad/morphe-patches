package vf;

import android.content.SharedPreferences;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d f24532e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public SharedPreferences f24533h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public SharedPreferences.Editor f24534i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f24535j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f24536k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f24537l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ d f24538m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f24539n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(d dVar, Continuation continuation) {
        super(continuation);
        this.f24538m = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24537l = obj;
        this.f24539n |= Integer.MIN_VALUE;
        return this.f24538m.migrate(this);
    }
}
