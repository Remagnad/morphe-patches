package w9;

import android.content.Context;
import android.net.Uri;
import android.util.Base64;
import android.util.Log;
import androidx.lifecycle.CoroutineLiveDataKt;
import gi.k;
import java.nio.charset.Charset;
import java.util.HashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.TimeoutKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class b extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24922e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ CoroutineScope f24923h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ d f24924i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Context f24925j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Uri f24926k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f24927l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ String f24928m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ boolean f24929n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ MutableStateFlow f24930o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ Uri f24931p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(CoroutineScope coroutineScope, d dVar, Context context, Uri uri, int i6, String str, boolean z2, MutableStateFlow mutableStateFlow, Uri uri2, Continuation continuation) {
        super(1, continuation);
        this.f24923h = coroutineScope;
        this.f24924i = dVar;
        this.f24925j = context;
        this.f24926k = uri;
        this.f24927l = i6;
        this.f24928m = str;
        this.f24929n = z2;
        this.f24930o = mutableStateFlow;
        this.f24931p = uri2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new b(this.f24923h, this.f24924i, this.f24925j, this.f24926k, this.f24927l, this.f24928m, this.f24929n, this.f24930o, this.f24931p, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((b) create((Continuation) obj)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24922e;
        if (i6 == 0) {
            uh.a.l0(obj);
            a aVar = new a(this.f24924i, this.f24925j, this.f24926k, this.f24927l, this.f24928m, this.f24929n, this.f24930o, this.f24931p, null);
            this.f24922e = 1;
            obj = TimeoutKt.withTimeoutOrNull(CoroutineLiveDataKt.DEFAULT_TIMEOUT, aVar, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        n nVar = (n) obj;
        Uri uri = this.f24926k;
        if (nVar == null) {
            String string = uri.toString();
            k.l(string, "uri.toString()");
            Charset charset = dn.a.f9100a;
            byte[] bytes = string.getBytes(charset);
            k.l(bytes, "this as java.lang.String).getBytes(charset)");
            byte[] bArrEncode = Base64.encode(bytes, 2);
            k.l(bArrEncode, "encode(uri.toString().to…eArray(), Base64.NO_WRAP)");
            Boxing.boxInt(Log.i("iconMaker", "getDrawableFromScope: timeout ".concat(new String(bArrEncode, charset))));
        }
        CoroutineScopeKt.cancel$default(this.f24923h, null, 1, null);
        HashMap map = this.f24924i.f24943b;
        String string2 = uri.toString();
        k.l(string2, "uri.toString()");
        map.remove(d.g(this.f24925j, string2));
        return n.f17980a;
    }
}
