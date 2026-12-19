package w9;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ d f24914e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f24915h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Uri f24916i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f24917j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ String f24918k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f24919l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ MutableStateFlow f24920m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ Uri f24921n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(d dVar, Context context, Uri uri, int i6, String str, boolean z2, MutableStateFlow mutableStateFlow, Uri uri2, Continuation continuation) {
        super(2, continuation);
        this.f24914e = dVar;
        this.f24915h = context;
        this.f24916i = uri;
        this.f24917j = i6;
        this.f24918k = str;
        this.f24919l = z2;
        this.f24920m = mutableStateFlow;
        this.f24921n = uri2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f24914e, this.f24915h, this.f24916i, this.f24917j, this.f24918k, this.f24919l, this.f24920m, this.f24921n, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a aVar = (a) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        aVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        d dVar = this.f24914e;
        dVar.getClass();
        Context context = this.f24915h;
        Uri uri = this.f24916i;
        int i6 = this.f24917j;
        String str = this.f24918k;
        Drawable drawableE = d.e(context, uri, i6, str);
        boolean z2 = this.f24919l;
        f fVar = dVar.f24942a;
        if (z2) {
            fVar.getClass();
            fVar.c(context, f.b(uri, str), drawableE);
        }
        if (drawableE == null) {
            Uri uri2 = this.f24921n;
            if (uri2 != null) {
                drawableE = d.e(context, uri2, i6, str);
                fVar.getClass();
                fVar.c(context, f.b(uri2, str), drawableE);
            } else {
                Uri uri3 = Uri.parse(android.support.v4.media.e.r("android.resource://", context.getPackageName(), "/2131231288"));
                k.l(uri3, "parse(this)");
                drawableE = new android.support.v4.media.n(uri3, (String) null).d(context);
            }
        }
        this.f24920m.setValue(drawableE);
        return n.f17980a;
    }
}
