package lk;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.graphics.Bitmap;
import android.graphics.Rect;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.PackageManagerWrapper;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.concurrent.CopyOnWriteArrayList;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t implements a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17261e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mk.a f17262h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AppItemCreator f17263i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final RecentTaskDataSource f17264j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySpacePackageSource f17265k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final GlobalSettingsDataSource f17266l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final mi.e f17267m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final CoroutineScope f17268n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final CoroutineDispatcher f17269o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final CoroutineDispatcher f17270p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f17271q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public CopyOnWriteArrayList f17272r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String[] f17273s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String[] f17274t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final pi.a f17275u;

    @Inject
    public t(@ApplicationContext Context context, mk.a aVar, AppItemCreator appItemCreator, RecentTaskDataSource recentTaskDataSource, HoneySpacePackageSource honeySpacePackageSource, GlobalSettingsDataSource globalSettingsDataSource, mi.e eVar, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2) {
        gi.k.m(context, "context");
        gi.k.m(aVar, "appsDao");
        gi.k.m(appItemCreator, "appItemCreator");
        gi.k.m(recentTaskDataSource, "recentTaskDataSource");
        gi.k.m(honeySpacePackageSource, "packageSource");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(eVar, "reflectionContainer");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        gi.k.m(coroutineDispatcher2, "defaultDispatcher");
        this.f17261e = context;
        this.f17262h = aVar;
        this.f17263i = appItemCreator;
        this.f17264j = recentTaskDataSource;
        this.f17265k = honeySpacePackageSource;
        this.f17266l = globalSettingsDataSource;
        this.f17267m = eVar;
        this.f17268n = coroutineScope;
        this.f17269o = coroutineDispatcher;
        this.f17270p = coroutineDispatcher2;
        this.f17271q = "FromRecent.Repository";
        this.f17272r = new CopyOnWriteArrayList();
        String[] stringArray = context.getResources().getStringArray(R.array.from_recent_block_array);
        gi.k.l(stringArray, "context.resources.getStr….from_recent_block_array)");
        this.f17273s = stringArray;
        String[] stringArray2 = context.getResources().getStringArray(R.array.package_block_array);
        gi.k.l(stringArray2, "context.resources.getStr…rray.package_block_array)");
        this.f17274t = stringArray2;
        this.f17275u = new pi.a(1);
    }

    /* JADX WARN: Code duplicated, block: B:38:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    public static final Object e(t tVar, Task task, Continuation continuation) {
        h hVar;
        int i6;
        ComponentName componentName;
        ComponentKey componentKey;
        boolean z2;
        Bitmap bitmapCreateBitmap;
        MutableLiveData<CharSequence> label;
        IconItem item;
        MutableLiveData<CharSequence> label2;
        CharSequence value;
        t tVar2 = tVar;
        Task task2 = task;
        tVar.getClass();
        if (continuation instanceof h) {
            hVar = (h) continuation;
            int i10 = hVar.f17218n;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                hVar.f17218n = i10 - Integer.MIN_VALUE;
            } else {
                hVar = new h(tVar2, continuation);
            }
        } else {
            hVar = new h(tVar2, continuation);
        }
        h hVar2 = hVar;
        Object obj = hVar2.f17216l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = hVar2.f17218n;
        CharSequence value2 = null;
        if (i11 == 0) {
            uh.a.l0(obj);
            ComponentName component = task2.key.getComponent();
            if (component != null && tVar2.g(component)) {
                i6 = task2.key.userId;
                MultiWindowUtils multiWindowUtils = MultiWindowUtils.INSTANCE;
                String packageName = component.getPackageName();
                gi.k.l(packageName, "componentName.packageName");
                if (multiWindowUtils.isSupportMultiWindow(tVar2.f17261e, packageName, i6)) {
                    ComponentKey componentKey2 = new ComponentKey(component, i6);
                    AppItemCreator appItemCreator = tVar2.f17263i;
                    hVar2.f17211e = tVar2;
                    hVar2.f17212h = task2;
                    hVar2.f17213i = component;
                    hVar2.f17214j = componentKey2;
                    hVar2.f17215k = i6;
                    hVar2.f17218n = 1;
                    Object objCreate = appItemCreator.create(-1, null, componentKey2, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, hVar2);
                    if (objCreate == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    componentName = component;
                    obj = objCreate;
                    componentKey = componentKey2;
                } else {
                    LogTagBuildersKt.info(tVar2, "getRecentItem not support multi window pkg=" + component.getPackageName());
                }
            }
            return null;
        }
        if (i11 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        int i12 = hVar2.f17215k;
        ComponentKey componentKey3 = hVar2.f17214j;
        componentName = hVar2.f17213i;
        Task task3 = hVar2.f17212h;
        t tVar3 = hVar2.f17211e;
        uh.a.l0(obj);
        i6 = i12;
        componentKey = componentKey3;
        task2 = task3;
        tVar2 = tVar3;
        FromRecentItem fromRecentItem = new FromRecentItem((IconItem) obj, componentKey, 0, null, null, null, 0, false, false, 508, null);
        fromRecentItem.setTaskId(task2.key.f4893id);
        IconItem item2 = fromRecentItem.getItem();
        if (item2 != null && (label2 = item2.getLabel()) != null && (value = label2.getValue()) != null) {
            z2 = value.length() == 0;
        }
        if (z2 && (item = fromRecentItem.getItem()) != null) {
            tVar2.getClass();
            ActivityInfo activityInfo = PackageManagerWrapper.getInstance().getActivityInfo(componentName, i6);
            item.setLabel(new MutableLiveData<>(activityInfo == null ? null : activityInfo.loadLabel(tVar2.f17261e.getPackageManager()).toString()));
        }
        if (ki.d.f16560i) {
            int taskId = fromRecentItem.getTaskId();
            tVar2.getClass();
            ThumbnailData taskThumbnail = ActivityManagerWrapper.getInstance().getTaskThumbnail(taskId, false);
            Bitmap bitmap = taskThumbnail.thumbnail;
            if (bitmap == null) {
                bitmapCreateBitmap = null;
            } else {
                int width = bitmap.getWidth();
                Rect rect = taskThumbnail.insets;
                int i13 = (width - rect.left) - rect.right;
                int height = taskThumbnail.thumbnail.getHeight();
                Rect rect2 = taskThumbnail.insets;
                int i14 = rect2.top;
                bitmapCreateBitmap = Bitmap.createBitmap(taskThumbnail.thumbnail, rect2.left, i14, i13, (height - i14) - rect2.bottom);
            }
            fromRecentItem.setThumbnail(bitmapCreateBitmap);
            fromRecentItem.setColorBackground(task2.colorBackground);
            IconItem item3 = fromRecentItem.getItem();
            if (item3 != null && (label = item3.getLabel()) != null) {
                value2 = label.getValue();
            }
            fromRecentItem.setLabel(String.valueOf(value2));
            fromRecentItem.setSecuredContents(task2.isLocked);
        }
        LogTagBuildersKt.info(tVar2, "getRecentItem item=" + fromRecentItem);
        return fromRecentItem;
    }

    public final boolean g(ComponentName componentName) {
        if (nm.j.b1(componentName.flattenToShortString(), this.f17273s)) {
            return false;
        }
        return !nm.j.b1(componentName.getPackageName(), this.f17274t);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17271q;
    }
}
