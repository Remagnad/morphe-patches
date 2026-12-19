package g9;

import android.content.Intent;
import android.net.Uri;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.samsung.android.gtscell.data.FieldName;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ChannelResult;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11704e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11705h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g f11706i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(g gVar, Continuation continuation) {
        super(2, continuation);
        this.f11706i = gVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f11706i, continuation);
        dVar.f11705h = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        String str;
        g gVar = this.f11706i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11704e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f11705h;
            try {
                JSONObject jSONObjectJ = g.j(gVar);
                if (jSONObjectJ != null) {
                    ArrayList arrayList = new ArrayList();
                    int i10 = 0;
                    String string = jSONObjectJ.getJSONArray("categories").getJSONObject(0).getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    gi.k.l(string, "it.getJSONArray(\"categor…      .getString(\"label\")");
                    JSONArray jSONArray = jSONObjectJ.getJSONArray("categories").getJSONObject(0).getJSONArray(FieldName.ITEMS);
                    gi.k.l(jSONArray, "it.getJSONArray(\"categor…   .getJSONArray(\"items\")");
                    int length = jSONArray.length();
                    while (true) {
                        str = gVar.f11746k;
                        if (i10 >= length) {
                            break;
                        }
                        c9.d dVar = new c9.d();
                        JSONObject jSONObject = jSONArray.getJSONObject(i10);
                        String string2 = jSONObject.getString("title");
                        gi.k.l(string2, "item.getString(\"title\")");
                        dVar.f4204a = string2;
                        dVar.f4210g = Uri.parse(jSONObject.getJSONObject("images").getString("small"));
                        String string3 = jSONObject.getJSONObject("links").getString("android");
                        gi.k.l(string3, "it");
                        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(string3));
                        intent.addFlags(32);
                        intent.addFlags(268468224);
                        intent.setPackage(str);
                        dVar.f4212i = intent;
                        arrayList.add(dVar);
                        i10++;
                    }
                    if (!arrayList.isEmpty()) {
                        c9.w0 w0Var = new c9.w0("PREDICT_CONTENTS", gVar.f11733h);
                        w0Var.f4272e.addAll(arrayList);
                        w0Var.f4275h = string;
                        producerScope.mo204trySendJP2dKIU(w0Var);
                        i9.c.f14208e.a("210", str, "count", String.valueOf(arrayList.size()));
                    }
                } else {
                    ChannelResult.m209boximpl(producerScope.mo204trySendJP2dKIU(new c9.v0("PREDICT_CONTENTS", gVar.f11733h)));
                }
            } catch (JSONException unused) {
                producerScope.mo204trySendJP2dKIU(new c9.v0("PREDICT_CONTENTS", gVar.f11733h));
            }
            f9.y1 y1Var = f9.y1.f10787i;
            this.f11704e = 1;
            if (ProduceKt.awaitClose(producerScope, y1Var, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
