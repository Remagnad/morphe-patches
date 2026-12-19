package wf;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import android.view.ViewGroup;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.database.SpaceDataExtractor;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.ui.common.dump.GoogleApprovalDump;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.HoneySpaceUIComponent;
import com.honeyspace.ui.common.model.SpaceDataInjector;
import com.honeyspace.ui.common.parser.DataParser;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import gi.k;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import mm.n;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends HoneySpaceUIComponent {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final DataParser f25036e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SpaceDataInjector f25037h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SpaceDataExtractor f25038i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final GoogleApprovalDump f25039j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyAppWidgetHostHolder f25040k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f25041l;

    @Inject
    public f(DataParser dataParser, SpaceDataInjector spaceDataInjector, SpaceDataExtractor spaceDataExtractor, GoogleApprovalDump googleApprovalDump, HoneyAppWidgetHostHolder honeyAppWidgetHostHolder) {
        k.m(dataParser, "dataParser");
        k.m(spaceDataInjector, "spaceDataInjector");
        k.m(spaceDataExtractor, "spaceDataExtractor");
        k.m(googleApprovalDump, "googleApprovalDump");
        k.m(honeyAppWidgetHostHolder, "appWidgetHostHolder");
        this.f25036e = dataParser;
        this.f25037h = spaceDataInjector;
        this.f25038i = spaceDataExtractor;
        this.f25039j = googleApprovalDump;
        this.f25040k = honeyAppWidgetHostHolder;
        this.f25041l = "HomeOnlySpace";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent, com.honeyspace.sdk.HoneySpace
    public final Object compose(ViewGroup viewGroup, byte[] bArr, Bundle bundle, Continuation continuation) throws XmlPullParserException, IOException {
        e eVar;
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i6 = eVar.f25035m;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f25035m = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new e(this, continuation);
            }
        } else {
            eVar = new e(this, continuation);
        }
        Object obj = eVar.f25033k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar.f25035m;
        if (i10 == 0) {
            uh.a.l0(obj);
            eVar.f25029e = this;
            eVar.f25030h = viewGroup;
            eVar.f25031i = bArr;
            eVar.f25032j = bundle;
            eVar.f25035m = 1;
            if (super.compose(viewGroup, bArr, bundle, eVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            bundle = eVar.f25032j;
            bArr = eVar.f25031i;
            viewGroup = eVar.f25030h;
            this = eVar.f25029e;
            uh.a.l0(obj);
        }
        this.f25036e.fillDefaultData();
        if (bArr != null) {
            this.f25037h.injectSpaceData(bArr);
        }
        this.f25040k.refreshHost();
        List<ItemGroupData> allScreens = this.getHoneyDataSource().getAllScreens();
        LogTagBuildersKt.info(this, "screenList : " + allScreens);
        for (ItemGroupData itemGroupData : allScreens) {
            Honey honeyCreateHoney = this.createHoney(new HoneyInfo(null, itemGroupData.getRefPackageName(), itemGroupData.getType(), 1, null), new HoneyData(itemGroupData.getId(), null, null, bundle, 6, null));
            if (honeyCreateHoney != null) {
                LogTagBuildersKt.info(this, "honey : " + honeyCreateHoney);
                viewGroup.addView(honeyCreateHoney.getView());
            }
        }
        this.goToLastInnerMode();
        return n.f17980a;
    }

    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent, com.honeyspace.sdk.HoneySpace
    public final void configurationChanged(Context context, Configuration configuration, int i6, boolean z2) {
        k.m(context, "uiContext");
        k.m(configuration, "newConfig");
        this.f25040k.refreshHost();
        super.configurationChanged(context, configuration, i6, z2);
    }

    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent
    public final void dump(String str, PrintWriter printWriter, boolean z2, List list) {
        k.m(str, "prefix");
        k.m(printWriter, "writer");
        k.m(list, "honeys");
        if (z2) {
            this.f25039j.dump(str, printWriter, list);
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((HoneyPot) it.next()).dump(str, printWriter, false);
        }
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public final Object extractSpaceData(String str, Continuation continuation) {
        return this.f25038i.extract(str, continuation);
    }

    @Override // com.honeyspace.ui.common.entity.HoneySpaceUIComponent, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25041l;
    }
}
