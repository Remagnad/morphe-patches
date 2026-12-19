package qf;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.os.UserManager;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.PeopleProviderUtils;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.PersonUtils;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.ItemSearchable;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.BadgeType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.ui.common.entity.HoneyUIComponent;
import com.honeyspace.ui.common.iconview.AppShortcutBadge;
import com.honeyspace.ui.common.iconview.AppShortcutBadgeCreator;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.util.BadgeInfoUpdater;
import com.sec.android.app.launcher.R;
import gi.k;
import i4.e;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.flow.StateFlow;
import x0.h;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements Honey, LogTag, ItemSearchable, BadgeInfoUpdater.BadgeUpdateCallback {

    @Inject
    public BadgeInfoUpdater badgeInfoUpdater;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f20929e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f20930h;

    @Inject
    public HoneyData honeyData;

    @Inject
    public HoneyInfo honeyInfo;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View f20931i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f20932j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public rf.a f20933k;

    @Inject
    public d(Context context) {
        k.m(context, "context");
        this.f20929e = context;
        this.f20930h = "IconHoney";
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0034  */
    public static final void a(d dVar) {
        IconItem iconItemC;
        ComponentKey componentKey;
        rf.a aVar = dVar.f20933k;
        if (aVar == null || (iconItemC = aVar.c()) == null) {
            return;
        }
        if (iconItemC instanceof AppItem) {
            componentKey = ((AppItem) iconItemC).getComponent();
        } else if (iconItemC instanceof ShortcutItem) {
            ShortcutItem shortcutItem = (ShortcutItem) iconItemC;
            ComponentName component = shortcutItem.getIntent().getComponent();
            if (component != null) {
                componentKey = new ComponentKey(component, shortcutItem.getUser());
            } else {
                componentKey = null;
            }
        } else {
            componentKey = null;
        }
        if (componentKey != null) {
            boolean z2 = true;
            boolean z3 = (UserHandleWrapper.INSTANCE.getMyUserId() == 0) && PersonUtils.INSTANCE.isWorkspaceUserId(componentKey.getUser());
            Context context = dVar.f20929e;
            if (z3) {
                UserHandle user = componentKey.getUser();
                UserManager userManager = (UserManager) context.getSystemService(UserManager.class);
                if (userManager.isUserUnlocked(user) && !userManager.isQuietModeEnabled(user)) {
                    z2 = false;
                }
                if (z2) {
                    LogTagBuildersKt.info(dVar, "sendActiveLaunchBroadcast : WorkspaceUser but user locked");
                    return;
                }
            }
            Intent intent = new Intent();
            intent.putExtra(PeopleProviderUtils.EXTRAS_KEY_PACKAGE_NAME, componentKey.getPackageName());
            if (z3) {
                intent.putExtra("userid", componentKey.getUser().semGetIdentifier());
                intent.setAction("com.samsung.DO_ACTIVE_LAUNCH_FOR_KNOX_LAUNCHER");
            } else {
                intent.setAction("com.samsung.DO_ACTIVE_LAUNCH");
            }
            try {
                LogTagBuildersKt.info(dVar, "sendActiveLaunchBroadcast " + iconItemC.getId());
                context.sendBroadcast(intent, "android.permission.START_ANY_ACTIVITY");
            } catch (SecurityException e3) {
                LogTagBuildersKt.errorInfo(dVar, "Error while sending broadcast : " + e3.getMessage());
            }
        }
    }

    @Override // com.honeyspace.sdk.Honey
    public final void announceForShow() {
        Honey.DefaultImpls.announceForShow(this);
    }

    public final HoneyInfo b() {
        HoneyInfo honeyInfo = this.honeyInfo;
        if (honeyInfo != null) {
            return honeyInfo;
        }
        k.Z("honeyInfo");
        throw null;
    }

    public final void c(IconItem iconItem) {
        if (iconItem instanceof AppItem) {
            AppShortcutBadge appShortcutBadgeCreate = AppShortcutBadgeCreator.INSTANCE.create(this.f20929e, ((AppItem) iconItem).getComponent());
            if (appShortcutBadgeCreate != null) {
                Drawable value = iconItem.getIcon().getValue();
                IconStyle value2 = iconItem.getStyle().getValue();
                Integer numValueOf = value2 != null ? Integer.valueOf(value2.getIconSize()) : null;
                if (value == null || numValueOf == null) {
                    return;
                }
                iconItem.getIcon().postValue(appShortcutBadgeCreate.get(value, numValueOf.intValue()));
            }
        }
    }

    @Override // com.honeyspace.sdk.Honey
    public final void changeState(HoneyState honeyState, float f10) {
        Honey.DefaultImpls.changeState(this, honeyState, f10);
    }

    @Override // com.honeyspace.sdk.Honey
    public final void clear() {
        IconItem iconItem;
        rf.a aVar = this.f20933k;
        MutableLiveData<h> supplier = (aVar == null || (iconItem = aVar.f21675h) == null) ? null : iconItem.getSupplier();
        if (supplier != null) {
            supplier.setValue(null);
        }
        this.honeyInfo = new HoneyInfo(null, null, b().getType(), 3, null);
        View view = this.f20931i;
        if (view != null) {
            ViewExtensionKt.removeFromParent(view);
        }
    }

    @Override // com.honeyspace.sdk.Honey
    public final void doOnStateChangeEnd(HoneyState honeyState) {
        Honey.DefaultImpls.doOnStateChangeEnd(this, honeyState);
    }

    @Override // com.honeyspace.sdk.Honey
    public final void doOnStateChangeStart(HoneyState honeyState, long j10, boolean z2) {
        Honey.DefaultImpls.doOnStateChangeStart(this, honeyState, j10, z2);
    }

    @Override // com.honeyspace.sdk.transition.CloseTarget
    public final CloseTarget.Value findCloseTarget(CloseTarget.Key key, boolean z2) {
        return Honey.DefaultImpls.findCloseTarget(this, key, z2);
    }

    @Override // com.honeyspace.sdk.Honey
    public final HoneyData getData() {
        HoneyData honeyData = this.honeyData;
        if (honeyData != null) {
            return honeyData;
        }
        k.Z("honeyData");
        throw null;
    }

    @Override // com.honeyspace.sdk.Honey
    public final StateFlow getDrawingFinishingState() {
        return Honey.DefaultImpls.getDrawingFinishingState(this);
    }

    @Override // com.honeyspace.sdk.Honey
    public final Honey getParent() {
        return b().getParentHoney();
    }

    @Override // com.honeyspace.sdk.Honey
    public final Honey getRoot() {
        return Honey.DefaultImpls.getRoot(this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f20930h;
    }

    @Override // com.honeyspace.sdk.transition.CloseTarget
    public final ModelItemSupplier getTargetItemSupplier(List list, CloseTarget.Key key, List list2) {
        return Honey.DefaultImpls.getTargetItemSupplier(this, list, key, list2);
    }

    @Override // com.honeyspace.sdk.Honey
    public final String getType() {
        return HoneyType.APPICON.getType();
    }

    /* JADX WARN: Code duplicated, block: B:30:0x009c  */
    @Override // com.honeyspace.sdk.Honey
    public final View getView() {
        if (this.f20931i == null) {
            View viewInflate = LayoutInflater.from(this.f20929e).inflate(R.layout.layout_appicon, (ViewGroup) null, false);
            int i6 = rf.a.f21673i;
            rf.a aVar = (rf.a) ViewDataBinding.bind(DataBindingUtil.getDefaultComponent(), viewInflate, R.layout.layout_appicon);
            HoneyData honeyData = this.honeyData;
            if (honeyData == null) {
                k.Z("honeyData");
                throw null;
            }
            List<Object> data = honeyData.getData();
            if (data != null) {
                Object obj = data.get(0);
                k.k(obj, "null cannot be cast to non-null type kotlin.String");
                this.f20932j = (String) obj;
                Object obj2 = data.get(1);
                IconItem iconItem = obj2 instanceof IconItem ? (IconItem) obj2 : null;
                if (iconItem != null) {
                    MutableLiveData<BadgeType> badgeType = iconItem.getBadgeType();
                    BadgeInfoUpdater badgeInfoUpdater = this.badgeInfoUpdater;
                    if (badgeInfoUpdater == null) {
                        k.Z("badgeInfoUpdater");
                        throw null;
                    }
                    badgeType.setValue(badgeInfoUpdater.getBadgeType().getValue());
                    c(iconItem);
                    aVar.d(iconItem);
                }
                Object parentHoney = b().getParentHoney();
                aVar.setLifecycleOwner(parentHoney instanceof HoneyUIComponent ? (HoneyUIComponent) parentHoney : null);
            }
            if (b().getParentHoney() == null) {
                aVar.f21674e.setOnTouchDownCallback(new c(this));
            } else {
                Honey parentHoney2 = b().getParentHoney();
                if (!k.d(parentHoney2 != null ? parentHoney2.getType() : null, HoneyType.VERTICAL_APPLIST.getType())) {
                    aVar.f21674e.setOnTouchDownCallback(new c(this));
                }
            }
            this.f20933k = aVar;
            this.f20931i = viewInflate;
        }
        View view = this.f20931i;
        if (view != null) {
            return view;
        }
        throw new IllegalStateException("RootView is not created".toString());
    }

    @Override // com.honeyspace.sdk.Honey
    public final boolean isRunningDrawingMonitor() {
        return Honey.DefaultImpls.isRunningDrawingMonitor(this);
    }

    @Override // com.honeyspace.sdk.ItemSearchable
    public final void locateApp(IconItem iconItem) {
        View view = this.f20931i;
        k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
        ((IconView) view).startBounceAnimation(false);
    }

    @Override // com.honeyspace.sdk.Honey
    public final void notifyOnShown() {
        Honey.DefaultImpls.notifyOnShown(this);
    }

    @Override // com.honeyspace.sdk.Honey
    public final void onCreate() {
        Honey.DefaultImpls.onCreate(this);
        rf.a aVar = this.f20933k;
        if (aVar != null) {
            Object parentHoney = b().getParentHoney();
            aVar.setLifecycleOwner(parentHoney instanceof HoneyUIComponent ? (HoneyUIComponent) parentHoney : null);
        }
        BadgeInfoUpdater badgeInfoUpdater = this.badgeInfoUpdater;
        if (badgeInfoUpdater != null) {
            badgeInfoUpdater.registerListener(this);
        } else {
            k.Z("badgeInfoUpdater");
            throw null;
        }
    }

    @Override // com.honeyspace.sdk.Honey
    public final void onDataChanged(um.a aVar) {
        Honey.DefaultImpls.onDataChanged(this, aVar);
    }

    @Override // com.honeyspace.sdk.Honey
    public final void onDestroy() {
        Honey.DefaultImpls.onDestroy(this);
        rf.a aVar = this.f20933k;
        if (aVar != null) {
            aVar.setLifecycleOwner(null);
        }
        TraceUtils.INSTANCE.setTag("IconHoney removeFromParent", new gf.a(8, this));
        BadgeInfoUpdater badgeInfoUpdater = this.badgeInfoUpdater;
        if (badgeInfoUpdater != null) {
            badgeInfoUpdater.unregisterListener(this);
        } else {
            k.Z("badgeInfoUpdater");
            throw null;
        }
    }

    @Override // com.honeyspace.sdk.Honey
    public final void onUiModeUpdated() {
        Honey.DefaultImpls.onUiModeUpdated(this);
    }

    @Override // com.honeyspace.ui.common.util.BadgeInfoUpdater.BadgeUpdateCallback
    public final void onUpdateBadge(BadgeType badgeType) {
        k.m(badgeType, SALogging.Constants.Detail.KEY_TYPE);
        HoneyData honeyData = this.honeyData;
        if (honeyData == null) {
            k.Z("honeyData");
            throw null;
        }
        List<Object> data = honeyData.getData();
        if (data != null) {
            Object obj = data.get(1);
            IconItem iconItem = obj instanceof IconItem ? (IconItem) obj : null;
            MutableLiveData<BadgeType> badgeType2 = iconItem != null ? iconItem.getBadgeType() : null;
            if (badgeType2 == null) {
                return;
            }
            badgeType2.setValue(badgeType);
        }
    }

    @Override // com.honeyspace.sdk.Honey
    public final void onUpdateWindowBounds() {
        Honey.DefaultImpls.onUpdateWindowBounds(this);
    }

    @Override // com.honeyspace.sdk.Honey
    public final void reapplyIconUI(IconStyle iconStyle) {
        k.m(iconStyle, "oriStyle");
    }

    @Override // com.honeyspace.sdk.Honey
    public final void reapplyUI() {
        Honey.DefaultImpls.reapplyUI(this);
    }

    @Override // com.honeyspace.sdk.ItemSearchable
    public final void resetLocatedApp() {
        View view = this.f20931i;
        k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
        ((IconView) view).stopBounceAnimation();
    }

    @Override // com.honeyspace.sdk.Honey
    public final void setEnableDrawingMonitor() {
        Honey.DefaultImpls.setEnableDrawingMonitor(this);
    }

    @Override // com.honeyspace.sdk.Honey
    public final void setStandAlone() {
        Honey.DefaultImpls.setStandAlone(this);
    }

    public final String toString() {
        IconItem iconItem;
        MutableLiveData<CharSequence> label;
        IconItem iconItem2;
        MutableLiveData<CharSequence> label2;
        CharSequence value = null;
        if (this.f20932j == null) {
            int i6 = -hashCode();
            rf.a aVar = this.f20933k;
            if (aVar != null && (iconItem = aVar.f21675h) != null && (label = iconItem.getLabel()) != null) {
                value = label.getValue();
            }
            return "IconHoney" + i6 + ": " + ((Object) value);
        }
        int i10 = -hashCode();
        String str = this.f20932j;
        if (str == null) {
            k.Z("iconType");
            throw null;
        }
        rf.a aVar2 = this.f20933k;
        if (aVar2 != null && (iconItem2 = aVar2.f21675h) != null && (label2 = iconItem2.getLabel()) != null) {
            value = label2.getValue();
        }
        StringBuilder sbL = e.l("IconHoney", i10, ": ", str, ", ");
        sbL.append((Object) value);
        return sbL.toString();
    }

    @Override // com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        rf.a aVar;
        List<Object> data;
        k.m(honeyData, "honeyData");
        this.honeyData = honeyData;
        if (honeyData.getData() == null || (aVar = this.f20933k) == null || (data = honeyData.getData()) == null) {
            return;
        }
        Object obj = data.get(0);
        k.k(obj, "null cannot be cast to non-null type kotlin.String");
        this.f20932j = (String) obj;
        Object obj2 = data.get(1);
        IconItem iconItem = obj2 instanceof IconItem ? (IconItem) obj2 : null;
        if (iconItem != null) {
            MutableLiveData<BadgeType> badgeType = iconItem.getBadgeType();
            BadgeInfoUpdater badgeInfoUpdater = this.badgeInfoUpdater;
            if (badgeInfoUpdater == null) {
                k.Z("badgeInfoUpdater");
                throw null;
            }
            badgeType.setValue(badgeInfoUpdater.getBadgeType().getValue());
            c(iconItem);
            aVar.d(iconItem);
        }
    }

    @Override // com.honeyspace.sdk.Honey
    public final void updateHoneyInfo(HoneyInfo honeyInfo) {
        k.m(honeyInfo, "honeyInfo");
        this.honeyInfo = honeyInfo;
    }
}
