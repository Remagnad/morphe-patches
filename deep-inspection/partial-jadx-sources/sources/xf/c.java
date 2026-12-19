package xf;

import android.content.SharedPreferences;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d f25636e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public SharedPreferences f25637h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public SharedPreferences.Editor f25638i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f25639j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f25640k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f25641l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ d f25642m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f25643n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(d dVar, Continuation continuation) {
        super(continuation);
        this.f25642m = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f25641l = obj;
        this.f25643n |= Integer.MIN_VALUE;
        return this.f25642m.migrate(this);
    }
}
