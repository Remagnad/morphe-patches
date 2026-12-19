package gl;

import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.graphics.drawable.BitmapDrawable;
import android.os.UserHandle;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.entity.AddToHomeSharedEventData;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.sec.android.app.launcher.AddItemActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12263e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AddItemActivity f12264h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ BitmapDrawable f12265i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ CharSequence f12266j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Intent f12267k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ UserHandle f12268l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ ShortcutInfo f12269m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(AddItemActivity addItemActivity, BitmapDrawable bitmapDrawable, CharSequence charSequence, Intent intent, UserHandle userHandle, ShortcutInfo shortcutInfo, Continuation continuation) {
        super(2, continuation);
        this.f12264h = addItemActivity;
        this.f12265i = bitmapDrawable;
        this.f12266j = charSequence;
        this.f12267k = intent;
        this.f12268l = userHandle;
        this.f12269m = shortcutInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f12264h, this.f12265i, this.f12266j, this.f12267k, this.f12268l, this.f12269m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12263e;
        if (i6 == 0) {
            uh.a.l0(obj);
            AddItemActivity addItemActivity = this.f12264h;
            MutableSharedFlow event = HoneySharedDataKt.getEvent((HoneySharedData) addItemActivity.f8112n.getValue(), "AddToHome");
            if (event != null) {
                int newHoneyId = ((HoneyDataSource) addItemActivity.f8113o.getValue()).getNewHoneyId();
                MutableLiveData mutableLiveData = new MutableLiveData(this.f12265i);
                MutableLiveData mutableLiveData2 = new MutableLiveData(this.f12266j);
                String uri = this.f12267k.toUri(0);
                gi.k.l(uri, "intent.toUri(0)");
                UserHandle userHandle = this.f12268l;
                gi.k.l(userHandle, "userHandle");
                AddToHomeSharedEventData addToHomeSharedEventData = new AddToHomeSharedEventData(uh.a.O(new ShortcutItem(newHoneyId, mutableLiveData, mutableLiveData2, null, null, null, null, null, null, null, null, null, null, uri, userHandle, this.f12269m.getExtras(), 8184, null)), false, false, "1072", 6, null);
                this.f12263e = 1;
                if (event.emit(addToHomeSharedEventData, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
