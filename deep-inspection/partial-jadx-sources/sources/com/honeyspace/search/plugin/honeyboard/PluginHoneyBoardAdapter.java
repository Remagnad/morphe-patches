package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.honeyspace.search.plugin.honeyboard.imageloader.LoaderIcon;
import com.samsung.android.gtscell.data.FieldName;
import com.samsung.android.honeyboard.plugins.board.PluginBoardCallback;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import q0.n;

/* JADX INFO: loaded from: classes.dex */
public abstract class PluginHoneyBoardAdapter extends k1 implements PluginHoneyBoardInterface {
    public static final Companion Companion = new Companion(null);
    private static final int DELAY_FOR_SCROLL_BACK_RECYCLER_VIEW = 200;
    protected static final int TYPE_VIEW_HOLDER_CONTACTS = 0;
    protected static final int TYPE_VIEW_HOLDER_GALLERY = 1;
    protected static final int TYPE_VIEW_HOLDER_MELON = 4;
    protected static final int TYPE_VIEW_HOLDER_NETFLIX = 5;
    private boolean mIsExpandedView;
    private final List<BeeContent> mList;
    private PluginBoardCallback mPluginCallback;
    private PluginTheme mPluginTheme;
    private RecyclerView mRecyclerView;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public PluginHoneyBoardAdapter(Context context) {
        k.m(context, "context");
        this.mPluginTheme = new PluginCommonTheme();
        this.mList = new ArrayList();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void collapseView$lambda$2$lambda$1(RecyclerView recyclerView, int i6) {
        k.m(recyclerView, "$it");
        recyclerView.scrollToPosition(0);
        recyclerView.scrollToPosition(i6);
    }

    public static /* synthetic */ void loadImage$default(PluginHoneyBoardAdapter pluginHoneyBoardAdapter, ImageView imageView, LoaderIcon loaderIcon, boolean z2, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: loadImage");
        }
        if ((i6 & 4) != 0) {
            z2 = true;
        }
        pluginHoneyBoardAdapter.loadImage(imageView, loaderIcon, z2);
    }

    public final void collapseView(int i6) {
        if (this.mIsExpandedView) {
            PluginBoardCallback pluginBoardCallback = this.mPluginCallback;
            if (pluginBoardCallback != null) {
                pluginBoardCallback.switchToDefaultViewSize();
            }
            RecyclerView recyclerView = this.mRecyclerView;
            if (recyclerView != null) {
                new Handler(Looper.getMainLooper()).postDelayed(new n(i6, 2, recyclerView), 200L);
            }
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public int getItemCount() {
        return this.mList.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public int getItemViewType(int i6) {
        BeeContent beeContent = this.mList.get(i6);
        if (beeContent instanceof ContactsBeeContent) {
            return 0;
        }
        if (beeContent instanceof GalleryBeeContent) {
            return 1;
        }
        if (beeContent instanceof MelonBeeContent) {
            return 4;
        }
        return beeContent instanceof NetflixBeeContent ? 5 : 0;
    }

    public final void loadImage(ImageView imageView, LoaderIcon loaderIcon, boolean z2) {
        if (imageView != null) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new PluginHoneyBoardAdapter$loadImage$1$1(loaderIcon, imageView, null), 3, null);
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public void onAttachedToRecyclerView(RecyclerView recyclerView) {
        k.m(recyclerView, "recyclerView");
        this.mRecyclerView = recyclerView;
    }

    @Override // androidx.recyclerview.widget.k1
    public void onBindViewHolder(t2 t2Var, int i6) {
        k.m(t2Var, "viewHolder");
        BeeContent beeContent = this.mList.get(i6);
        PluginTheme pluginTheme = this.mPluginTheme;
        k.j(pluginTheme);
        onBindViewHolder(t2Var, i6, beeContent, pluginTheme, this.mPluginCallback);
    }

    @Override // androidx.recyclerview.widget.k1
    public t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        k.m(viewGroup, "viewGroup");
        return getCreatedViewHolder(viewGroup);
    }

    public final void setExpandedStatus(boolean z2) {
        this.mIsExpandedView = z2;
    }

    public final void setItems(List<? extends BeeContent> list) {
        k.m(list, FieldName.ITEMS);
        this.mList.clear();
        this.mList.addAll(list);
        notifyDataSetChanged();
    }

    public final void setPluginCallback(PluginBoardCallback pluginBoardCallback) {
        this.mPluginCallback = pluginBoardCallback;
    }

    public PluginHoneyBoardAdapter(Context context, PluginTheme pluginTheme) {
        k.m(context, "context");
        k.m(pluginTheme, "pluginTheme");
        this.mPluginTheme = new PluginCommonTheme();
        this.mList = new ArrayList();
        this.mPluginTheme = pluginTheme;
    }
}
