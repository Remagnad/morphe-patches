package q4;

import android.content.Context;
import android.util.Log;
import com.android.homescreen.settings.AboutPageActivity;
import com.honeyspace.common.stub.ExtukManager;
import com.honeyspace.common.stub.SamsungAccountManager;
import com.honeyspace.common.stub.StubUtils;
import com.samsung.android.service.EngineeringMode.EngineeringModeManager;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ AboutPageActivity f20501e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(AboutPageActivity aboutPageActivity, Continuation continuation) {
        super(2, continuation);
        this.f20501e = aboutPageActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f20501e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        int i6;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        e1 e1Var = this.f20501e.f4763p;
        if (e1Var == null) {
            return null;
        }
        String str = e1Var.f20525b;
        try {
            ExtukManager extukManager = e1Var.f20527d;
            if (extukManager == null || e1Var.f20526c == null) {
                i6 = EngineeringModeManager.ERROR_EM_SERVICE;
            } else {
                Context context = e1Var.f20524a;
                String extuk = extukManager.getExtuk();
                SamsungAccountManager samsungAccountManager = e1Var.f20526c;
                gi.k.j(samsungAccountManager);
                String updateCheckUri = StubUtils.getUpdateCheckUri(context, extuk, samsungAccountManager.getCountryCode());
                SamsungAccountManager samsungAccountManager2 = e1Var.f20526c;
                gi.k.j(samsungAccountManager2);
                String accessToken = samsungAccountManager2.getAccessToken();
                SamsungAccountManager samsungAccountManager3 = e1Var.f20526c;
                gi.k.j(samsungAccountManager3);
                HttpURLConnection httpURLConnectionCreateHttpConnection = StubUtils.createHttpConnection(updateCheckUri, accessToken, samsungAccountManager3.getAuthServerUrl());
                gi.k.l(httpURLConnectionCreateHttpConnection, "url");
                i6 = new android.support.v4.media.n(httpURLConnectionCreateHttpConnection).i();
            }
        } catch (MalformedURLException e3) {
            Log.e(str, e3.toString());
        } catch (IOException e10) {
            Log.e(str, e10.toString());
        }
        return Boxing.boxInt(i6);
    }
}
