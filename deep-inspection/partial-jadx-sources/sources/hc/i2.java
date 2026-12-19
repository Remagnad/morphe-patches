package hc;

import android.app.ActivityManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.drawable.Drawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.widget.ImageView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.taskScene.TaskSceneData;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.common.util.SplitBounds;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class i2 extends androidx.recyclerview.widget.k1 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final m2 f13332e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final IconItem f13333h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySharedData f13334i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyActionController f13335j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyScreenManager f13336k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final cc.f f13337l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f13338m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public RecyclerView f13339n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final mm.j f13340o;

    public i2(m2 m2Var, IconItem iconItem, HoneySharedData honeySharedData, HoneyActionController honeyActionController, HoneyScreenManager honeyScreenManager, cc.f fVar) {
        gi.k.m(m2Var, "parentHoneyPot");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyActionController, "honeyActionController");
        gi.k.m(fVar, "taskUtil");
        this.f13332e = m2Var;
        this.f13333h = iconItem;
        this.f13334i = honeySharedData;
        this.f13335j = honeyActionController;
        this.f13336k = honeyScreenManager;
        this.f13337l = fVar;
        this.f13338m = "PreviewWindowListAdaptor";
        this.f13340o = gi.k.G(new c(4, this));
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:32:0x00be  */
    /* JADX WARN: Code duplicated, block: B:38:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:39:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:42:0x00fd A[LOOP:2: B:40:0x00f7->B:42:0x00fd, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:45:0x012a  */
    /* JADX WARN: Code duplicated, block: B:47:0x013b  */
    /* JADX WARN: Code duplicated, block: B:49:0x0150  */
    /* JADX WARN: Code duplicated, block: B:51:0x0166  */
    /* JADX WARN: Code duplicated, block: B:53:0x0192  */
    /* JADX WARN: Code duplicated, block: B:54:0x019d  */
    /* JADX WARN: Code duplicated, block: B:58:0x00cc A[EDGE_INSN: B:58:0x00cc->B:36:0x00cc BREAK  A[LOOP:0: B:27:0x00a6->B:60:?, LOOP_LABEL: LOOP:0: B:27:0x00a6->B:60:?], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:59:0x00cb A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:61:? A[LOOP:1: B:30:0x00b8->B:61:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object a(i2 i2Var, ImageView imageView, int i6, Continuation continuation) {
        c2 c2Var;
        Resources resources;
        kotlin.jvm.internal.z zVar;
        i2 i2Var2;
        ImageView imageView2;
        Resources resources2;
        kotlin.jvm.internal.z zVar2;
        CoroutineScope viewScope;
        cc.f fVar;
        Iterator it;
        fc.o oVar;
        ArrayList arrayList;
        Iterator it2;
        Bitmap bitmap;
        float dimensionPixelSize;
        float dimensionPixelSize2;
        float scaledHeight;
        Iterator it3;
        i2Var.getClass();
        if (continuation instanceof c2) {
            c2Var = (c2) continuation;
            int i10 = c2Var.f13232n;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c2Var.f13232n = i10 - Integer.MIN_VALUE;
            } else {
                c2Var = new c2(i2Var, continuation);
            }
        } else {
            c2Var = new c2(i2Var, continuation);
        }
        Object obj = c2Var.f13230l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = c2Var.f13232n;
        if (i11 == 0) {
            uh.a.l0(obj);
            resources = i2Var.f13332e.getContext().getResources();
            zVar = new kotlin.jvm.internal.z();
            zVar.f16619e = new ArrayList();
            RecyclerView recyclerView = i2Var.f13339n;
            Job jobLaunch$default = (recyclerView == null || (viewScope = ViewExtensionKt.getViewScope(recyclerView)) == null) ? null : BuildersKt__Builders_commonKt.launch$default(viewScope, null, null, new d2(zVar, i2Var, null), 3, null);
            if (jobLaunch$default != null) {
                c2Var.f13225e = i2Var;
                c2Var.f13226h = imageView;
                c2Var.f13227i = resources;
                c2Var.f13228j = zVar;
                c2Var.f13229k = i6;
                c2Var.f13232n = 1;
                if (jobLaunch$default.join(c2Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                i2Var2 = i2Var;
                imageView2 = imageView;
                resources2 = resources;
                zVar2 = zVar;
            }
            fVar = i2Var.f13337l;
            List list = (List) zVar.f16619e;
            gi.k.l(resources, "res");
            fVar.getClass();
            gi.k.m(list, "splitScreenItems");
            it = list.iterator();
            loop0: while (true) {
                if (it.hasNext()) {
                    oVar = null;
                    break;
                }
                oVar = (fc.o) it.next();
                it3 = oVar.f11021a.iterator();
                while (it3.hasNext()) {
                    if (((Task) it3.next()).key.f4893id == i6) {
                        break loop0;
                    }
                }
            }
            if (oVar == null) {
                bitmap = null;
            } else {
                kotlin.jvm.internal.z zVar3 = new kotlin.jvm.internal.z();
                b2.c cVar = new b2.c(fVar, oVar, zVar3, resources, 2);
                List list2 = oVar.f11021a;
                gi.k.m(list2, "tasks");
                SplitBounds splitBounds = oVar.f11022b;
                gi.k.m(splitBounds, "splitBounds");
                arrayList = new ArrayList();
                it2 = list2.iterator();
                while (it2.hasNext()) {
                    ThumbnailData taskThumbnail = ActivityManagerWrapper.getInstance().getTaskThumbnail(((Task) it2.next()).key.f4893id, false);
                    gi.k.l(taskThumbnail, "getInstance().getTaskThumbnail(taskId, false)");
                    arrayList.add(new TaskSceneData(taskThumbnail));
                }
                cVar.invoke(TaskSceneExtensionKt.sortToThumbnailBy(arrayList, splitBounds));
                bitmap = (Bitmap) zVar3.f16619e;
            }
            if (bitmap == null) {
                i2Var.f13337l.getClass();
                bitmap = ActivityManagerWrapper.getInstance().getTaskThumbnail(i6, false).thumbnail;
            }
            if (bitmap == null) {
                int dimensionPixelSize3 = resources.getDimensionPixelSize(R.dimen.preview_window_preview_default_icon_size);
                Drawable value = i2Var.f13333h.getIcon().getValue();
                Bitmap bitmapCreateScaledBitmap = value != null ? Bitmap.createScaledBitmap(k9.a.v0(value, 0, 0, 7), dimensionPixelSize3, dimensionPixelSize3, true) : null;
                imageView.setScaleType(ImageView.ScaleType.CENTER);
                imageView.setAlpha(0.7f);
                bitmap = bitmapCreateScaledBitmap;
            } else {
                imageView.setScaleType(ImageView.ScaleType.MATRIX);
                Matrix imageMatrix = imageView.getImageMatrix();
                imageMatrix.reset();
                dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.preview_window_preview_width);
                dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.preview_window_preview_height);
                if (bitmap.getHeight() * dimensionPixelSize > bitmap.getWidth() * dimensionPixelSize2) {
                    scaledHeight = dimensionPixelSize / bitmap.getScaledWidth(resources.getDisplayMetrics());
                } else {
                    scaledHeight = dimensionPixelSize2 / bitmap.getScaledHeight(resources.getDisplayMetrics());
                }
                imageMatrix.postScale(scaledHeight, scaledHeight, 0.0f, 0.0f);
                imageView.setImageMatrix(imageMatrix);
            }
            imageView.setImageBitmap(bitmap);
            return imageView;
        }
        if (i11 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        i6 = c2Var.f13229k;
        zVar2 = c2Var.f13228j;
        resources2 = c2Var.f13227i;
        imageView2 = c2Var.f13226h;
        i2Var2 = c2Var.f13225e;
        uh.a.l0(obj);
        zVar = zVar2;
        resources = resources2;
        i2Var = i2Var2;
        imageView = imageView2;
        fVar = i2Var.f13337l;
        List list3 = (List) zVar.f16619e;
        gi.k.l(resources, "res");
        fVar.getClass();
        gi.k.m(list3, "splitScreenItems");
        it = list3.iterator();
        loop0: while (true) {
            if (it.hasNext()) {
                oVar = null;
                break;
            }
            oVar = (fc.o) it.next();
            it3 = oVar.f11021a.iterator();
            while (it3.hasNext()) {
                if (((Task) it3.next()).key.f4893id == i6) {
                    break loop0;
                    break loop0;
                }
            }
        }
        if (oVar == null) {
            bitmap = null;
        } else {
            kotlin.jvm.internal.z zVar4 = new kotlin.jvm.internal.z();
            b2.c cVar2 = new b2.c(fVar, oVar, zVar4, resources, 2);
            List list4 = oVar.f11021a;
            gi.k.m(list4, "tasks");
            SplitBounds splitBounds2 = oVar.f11022b;
            gi.k.m(splitBounds2, "splitBounds");
            arrayList = new ArrayList();
            it2 = list4.iterator();
            while (it2.hasNext()) {
                ThumbnailData taskThumbnail2 = ActivityManagerWrapper.getInstance().getTaskThumbnail(((Task) it2.next()).key.f4893id, false);
                gi.k.l(taskThumbnail2, "getInstance().getTaskThumbnail(taskId, false)");
                arrayList.add(new TaskSceneData(taskThumbnail2));
            }
            cVar2.invoke(TaskSceneExtensionKt.sortToThumbnailBy(arrayList, splitBounds2));
            bitmap = (Bitmap) zVar4.f16619e;
        }
        if (bitmap == null) {
            i2Var.f13337l.getClass();
            bitmap = ActivityManagerWrapper.getInstance().getTaskThumbnail(i6, false).thumbnail;
        }
        if (bitmap == null) {
            int dimensionPixelSize4 = resources.getDimensionPixelSize(R.dimen.preview_window_preview_default_icon_size);
            Drawable value2 = i2Var.f13333h.getIcon().getValue();
            if (value2 != null) {
            }
            imageView.setScaleType(ImageView.ScaleType.CENTER);
            imageView.setAlpha(0.7f);
            bitmap = bitmapCreateScaledBitmap;
        } else {
            imageView.setScaleType(ImageView.ScaleType.MATRIX);
            Matrix imageMatrix2 = imageView.getImageMatrix();
            imageMatrix2.reset();
            dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.preview_window_preview_width);
            dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.preview_window_preview_height);
            if (bitmap.getHeight() * dimensionPixelSize > bitmap.getWidth() * dimensionPixelSize2) {
                scaledHeight = dimensionPixelSize / bitmap.getScaledWidth(resources.getDisplayMetrics());
            } else {
                scaledHeight = dimensionPixelSize2 / bitmap.getScaledHeight(resources.getDisplayMetrics());
            }
            imageMatrix2.postScale(scaledHeight, scaledHeight, 0.0f, 0.0f);
            imageView.setImageMatrix(imageMatrix2);
        }
        imageView.setImageBitmap(bitmap);
        return imageView;
    }

    public static void b(View view, boolean z2) {
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        ViewPropertyAnimator duration;
        if (view == null || (viewPropertyAnimatorAnimate = view.animate()) == null) {
            return;
        }
        ViewPropertyAnimator viewPropertyAnimatorAlpha = viewPropertyAnimatorAnimate.alpha(z2 ? 1.0f : 0.0f);
        if (viewPropertyAnimatorAlpha == null || (duration = viewPropertyAnimatorAlpha.setDuration(300L)) == null) {
            return;
        }
        duration.start();
    }

    public static void c(i2 i2Var, PanelState panelState) {
        CoroutineScope viewScope;
        View rootView = i2Var.f13332e.getRootView();
        if (rootView == null || (viewScope = ViewExtensionKt.getViewScope(rootView)) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(viewScope, null, null, new f2(0L, i2Var, null, panelState, null), 3, null);
    }

    public static void d(i2 i2Var, PanelState panelState) {
        CoroutineScope viewScope;
        View rootView = i2Var.f13332e.getRootView();
        if (rootView == null || (viewScope = ViewExtensionKt.getViewScope(rootView)) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(viewScope, null, null, new g2(0L, i2Var, null, panelState, null), 3, null);
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        IconItem iconItem = this.f13333h;
        gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        return Integer.min(6, ((AppItem) iconItem).getRunningTaskIdList().size());
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13338m;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onAttachedToRecyclerView(RecyclerView recyclerView) {
        gi.k.m(recyclerView, "recyclerView");
        this.f13339n = recyclerView;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(androidx.recyclerview.widget.t2 t2Var, int i6) {
        int iIntValue;
        CoroutineScope viewScope;
        final z1 z1Var = (z1) t2Var;
        gi.k.m(z1Var, "holder");
        IconItem iconItem = this.f13333h;
        gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        AppItem appItem = (AppItem) iconItem;
        if (appItem.getRunningTaskIdList().size() <= 6) {
            Integer num = appItem.getRunningTaskIdList().get(i6);
            gi.k.l(num, "{\n            appItem.ru…dList[position]\n        }");
            iIntValue = num.intValue();
        } else {
            Integer num2 = appItem.getRunningTaskIdList().get((appItem.getRunningTaskIdList().size() - 6) + i6);
            gi.k.l(num2, "{\n            var offset…ition + offset]\n        }");
            iIntValue = num2.intValue();
        }
        int i10 = iIntValue;
        z1Var.f13583h = i10;
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        ActivityManager.RunningTaskInfo runningTaskInfoB = this.f13337l.b(i10);
        String label = null;
        ActivityManager.TaskDescription taskDescription = runningTaskInfoB != null ? runningTaskInfoB.taskDescription : null;
        final int i11 = 1;
        final int i12 = 0;
        if ((taskDescription != null ? taskDescription.getLabel() : null) != null) {
            String label2 = taskDescription.getLabel();
            gi.k.l(label2, "taskDesc.label");
            if (!(label2.length() == 0)) {
                label = taskDescription.getLabel();
            }
        }
        zVar.f16619e = label;
        if (label == null) {
            zVar.f16619e = (String) appItem.getLabel().getValue();
        }
        Object obj = zVar.f16619e;
        ec.g gVar = z1Var.f13582e;
        if (obj != null) {
            gVar.f9684j.setText((CharSequence) obj);
        }
        LogTagBuildersKt.info(this, "[Preview] onBindViewHolder label: " + ((Object) gVar.f9684j.getText()) + " position: " + i6);
        ImageView imageView = gVar.f9683i;
        RecyclerView recyclerView = this.f13339n;
        if (recyclerView != null && (viewScope = ViewExtensionKt.getViewScope(recyclerView)) != null) {
            BuildersKt__Builders_commonKt.launch$default(viewScope, null, null, new e2(this, imageView, i10, zVar, null), 3, null);
        }
        gVar.f9683i.setOnClickListener(new View.OnClickListener(this) { // from class: hc.y1

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ i2 f13575h;

            {
                this.f13575h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i13 = i12;
                z1 z1Var2 = z1Var;
                i2 i2Var = this.f13575h;
                switch (i13) {
                    case 0:
                        gi.k.m(i2Var, "this$0");
                        gi.k.m(z1Var2, "$holder");
                        SALogging.insertEventLogDeX$default((SALogging) i2Var.f13340o.getValue(), i2Var.f13332e.getContext(), "900", SALogging.Constants.Event.NEW_DEX_TAP_MULTI_INSTANCE_WINDOW_TASKBAR, 0L, null, null, 56, null);
                        int i14 = z1Var2.f13583h;
                        cc.f fVar = i2Var.f13337l;
                        Object systemService = fVar.f4509e.getSystemService("activity");
                        gi.k.k(systemService, "null cannot be cast to non-null type android.app.ActivityManager");
                        ActivityManager activityManager = (ActivityManager) systemService;
                        if (i14 > 0) {
                            activityManager.moveTaskToFront(i14, 2);
                        } else {
                            LogTagBuildersKt.info(fVar, "moveToFront, taskId is wrong. taskId=" + i14);
                        }
                        PanelState panelState = PanelState.CLOSE;
                        i2.d(i2Var, panelState);
                        i2.c(i2Var, panelState);
                        if (i2Var.f13336k.isDexAppsPanelOpen()) {
                            gi.k.l(view, "view");
                            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new a2(i2Var, view, null), 3, null);
                        }
                        break;
                    default:
                        gi.k.m(i2Var, "this$0");
                        gi.k.m(z1Var2, "$holder");
                        i2Var.f13337l.g(z1Var2.f13583h);
                        IconItem iconItem2 = i2Var.f13333h;
                        gi.k.k(iconItem2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                        AppItem appItem2 = (AppItem) iconItem2;
                        if (appItem2.getRunningTaskIdList().size() == 1) {
                            PanelState panelState2 = PanelState.CLOSE;
                            i2.d(i2Var, panelState2);
                            i2.c(i2Var, panelState2);
                        } else {
                            appItem2.getRunningTaskIdList().remove(Integer.valueOf(z1Var2.f13583h));
                            int size = appItem2.getRunningTaskIdList().size();
                            int i15 = 0;
                            boolean z2 = 1 <= size && size < 4;
                            m2 m2Var = i2Var.f13332e;
                            if (!z2) {
                                int size2 = appItem2.getRunningTaskIdList().size() <= 3 ? appItem2.getRunningTaskIdList().size() : 3;
                                m2Var.getContext();
                                GridLayoutManager gridLayoutManager = new GridLayoutManager(size2);
                                gridLayoutManager.R = new h2(i2Var, i15);
                                RecyclerView recyclerView2 = i2Var.f13339n;
                                if (recyclerView2 != null) {
                                    recyclerView2.setLayoutManager(gridLayoutManager);
                                }
                                i2Var.notifyDataSetChanged();
                            } else {
                                BuildersKt__Builders_commonKt.launch$default(m2Var.getHoneyPotScope(), null, null, new b2(i2Var, null), 3, null);
                            }
                        }
                        break;
                }
            }
        });
        gVar.f9681e.setOnClickListener(new View.OnClickListener(this) { // from class: hc.y1

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ i2 f13575h;

            {
                this.f13575h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i13 = i11;
                z1 z1Var2 = z1Var;
                i2 i2Var = this.f13575h;
                switch (i13) {
                    case 0:
                        gi.k.m(i2Var, "this$0");
                        gi.k.m(z1Var2, "$holder");
                        SALogging.insertEventLogDeX$default((SALogging) i2Var.f13340o.getValue(), i2Var.f13332e.getContext(), "900", SALogging.Constants.Event.NEW_DEX_TAP_MULTI_INSTANCE_WINDOW_TASKBAR, 0L, null, null, 56, null);
                        int i14 = z1Var2.f13583h;
                        cc.f fVar = i2Var.f13337l;
                        Object systemService = fVar.f4509e.getSystemService("activity");
                        gi.k.k(systemService, "null cannot be cast to non-null type android.app.ActivityManager");
                        ActivityManager activityManager = (ActivityManager) systemService;
                        if (i14 > 0) {
                            activityManager.moveTaskToFront(i14, 2);
                        } else {
                            LogTagBuildersKt.info(fVar, "moveToFront, taskId is wrong. taskId=" + i14);
                        }
                        PanelState panelState = PanelState.CLOSE;
                        i2.d(i2Var, panelState);
                        i2.c(i2Var, panelState);
                        if (i2Var.f13336k.isDexAppsPanelOpen()) {
                            gi.k.l(view, "view");
                            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new a2(i2Var, view, null), 3, null);
                        }
                        break;
                    default:
                        gi.k.m(i2Var, "this$0");
                        gi.k.m(z1Var2, "$holder");
                        i2Var.f13337l.g(z1Var2.f13583h);
                        IconItem iconItem2 = i2Var.f13333h;
                        gi.k.k(iconItem2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                        AppItem appItem2 = (AppItem) iconItem2;
                        if (appItem2.getRunningTaskIdList().size() == 1) {
                            PanelState panelState2 = PanelState.CLOSE;
                            i2.d(i2Var, panelState2);
                            i2.c(i2Var, panelState2);
                        } else {
                            appItem2.getRunningTaskIdList().remove(Integer.valueOf(z1Var2.f13583h));
                            int size = appItem2.getRunningTaskIdList().size();
                            int i15 = 0;
                            boolean z2 = 1 <= size && size < 4;
                            m2 m2Var = i2Var.f13332e;
                            if (!z2) {
                                int size2 = appItem2.getRunningTaskIdList().size() <= 3 ? appItem2.getRunningTaskIdList().size() : 3;
                                m2Var.getContext();
                                GridLayoutManager gridLayoutManager = new GridLayoutManager(size2);
                                gridLayoutManager.R = new h2(i2Var, i15);
                                RecyclerView recyclerView2 = i2Var.f13339n;
                                if (recyclerView2 != null) {
                                    recyclerView2.setLayoutManager(gridLayoutManager);
                                }
                                i2Var.notifyDataSetChanged();
                            } else {
                                BuildersKt__Builders_commonKt.launch$default(m2Var.getHoneyPotScope(), null, null, new b2(i2Var, null), 3, null);
                            }
                        }
                        break;
                }
            }
        });
        gVar.f9682h.setOnHoverListener(new com.android.systemui.shared.rotation.b(i11, this));
    }

    @Override // androidx.recyclerview.widget.k1
    public final androidx.recyclerview.widget.t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        int i10 = ec.g.f9680k;
        ec.g gVar = (ec.g) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.preview_window_item, viewGroup, false, DataBindingUtil.getDefaultComponent());
        gi.k.l(gVar, "inflate(\n            Lay…          false\n        )");
        gVar.setLifecycleOwner(this.f13332e);
        return new z1(gVar);
    }
}
