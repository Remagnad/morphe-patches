package uf;

import android.os.Bundle;
import android.view.ViewGroup;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.common.entity.HoneySpaceUIComponent;
import com.honeyspace.ui.common.parser.DataParser;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends HoneySpaceUIComponent {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final DataParser f24005e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f24006h;

    @Inject
    public e(DataParser dataParser) {
        k.m(dataParser, "dataParser");
        this.f24005e = dataParser;
        this.f24006h = "DexSpace";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent, com.honeyspace.sdk.HoneySpace
    public final Object compose(ViewGroup viewGroup, byte[] bArr, Bundle bundle, Continuation continuation) {
        d dVar;
        if (continuation instanceof d) {
            dVar = (d) continuation;
            int i6 = dVar.f24004l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                dVar.f24004l = i6 - Integer.MIN_VALUE;
            } else {
                dVar = new d(this, continuation);
            }
        } else {
            dVar = new d(this, continuation);
        }
        Object obj = dVar.f24002j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = dVar.f24004l;
        if (i10 == 0) {
            uh.a.l0(obj);
            dVar.f23999e = this;
            dVar.f24000h = viewGroup;
            dVar.f24001i = bundle;
            dVar.f24004l = 1;
            if (super.compose(viewGroup, bArr, bundle, dVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            bundle = dVar.f24001i;
            viewGroup = dVar.f24000h;
            this = dVar.f23999e;
            uh.a.l0(obj);
        }
        this.f24005e.fillDefaultData();
        HoneyType honeyType = HoneyType.HOME_SCREEN;
        Honey honeyCreateHoney = this.createHoney(new HoneyInfo(null, null, honeyType.getType(), 1, null), new HoneyData(this.getHoneyDataSource().getHoneyGroupData(honeyType.getType(), DeviceStatusSource.Companion.getDISPLAY_MAIN()).get(0).getId(), null, null, bundle, 6, null));
        if (honeyCreateHoney != null) {
            LogTagBuildersKt.info(this, "honey : " + honeyCreateHoney);
            viewGroup.addView(honeyCreateHoney.getView());
        }
        return n.f17980a;
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public final Object extractSpaceData(String str, Continuation continuation) {
        return null;
    }

    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24006h;
    }
}
