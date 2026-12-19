package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.net.Uri;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.recyclerview.widget.t2;
import com.honeyspace.search.plugin.honeyboard.imageloader.UriLoaderIcon;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.samsung.android.honeyboard.plugins.board.PluginBoardCallback;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class GalleryPluginHoneyBoardAdapter extends PluginHoneyBoardAdapter {
    private int mWidth;

    public static final class ViewHolder extends t2 {
        private ImageView mImageView;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(View view) {
            super(view);
            k.m(view, "v");
            View viewFindViewById = view.findViewById(R.id.image_view);
            k.l(viewFindViewById, "v.findViewById(R.id.image_view)");
            this.mImageView = (ImageView) viewFindViewById;
        }

        public final ImageView getMImageView() {
            return this.mImageView;
        }

        public final void setMImageView(ImageView imageView) {
            k.m(imageView, "<set-?>");
            this.mImageView = imageView;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GalleryPluginHoneyBoardAdapter(Context context) {
        super(context);
        k.m(context, "context");
    }

    private final void itemViewResize(ViewHolder viewHolder) {
        int i6 = this.mWidth / 8;
        ViewGroup.LayoutParams layoutParams = viewHolder.itemView.getLayoutParams();
        int i10 = this.mWidth;
        layoutParams.width = i10 + i6;
        layoutParams.height = i10 + i6;
        viewHolder.itemView.setLayoutParams(layoutParams);
        int i11 = i6 / 2;
        viewHolder.itemView.setPadding(i11, i11, i11, i11);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$2(PluginBoardCallback pluginBoardCallback, BeeContent beeContent, GalleryPluginHoneyBoardAdapter galleryPluginHoneyBoardAdapter, int i6, View view) {
        k.m(beeContent, "$beeContent");
        k.m(galleryPluginHoneyBoardAdapter, "this$0");
        if (pluginBoardCallback != null) {
            pluginBoardCallback.commitContentUri(beeContent.getUri(), WidgetSearchProvider.MIME_TYPE_PNG);
            galleryPluginHoneyBoardAdapter.collapseView(i6);
        }
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardInterface
    public t2 getCreatedViewHolder(ViewGroup viewGroup) {
        k.m(viewGroup, "viewGroup");
        View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.plugin_honeyboard_gallery_item, viewGroup, false);
        k.l(viewInflate, "from(viewGroup.context)\n…y_item, viewGroup, false)");
        return new ViewHolder(viewInflate);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardInterface
    public void onBindViewHolder(t2 t2Var, int i6, BeeContent beeContent, PluginTheme pluginTheme, PluginBoardCallback pluginBoardCallback) {
        k.m(t2Var, "viewHolder");
        k.m(beeContent, "beeContent");
        k.m(pluginTheme, "pluginTheme");
        ViewHolder viewHolder = (ViewHolder) t2Var;
        viewHolder.getMImageView().setImageDrawable(null);
        Uri uri = beeContent.getUri();
        if (uri != null) {
            PluginHoneyBoardAdapter.loadImage$default(this, viewHolder.getMImageView(), new UriLoaderIcon(uri, null), false, 4, null);
        }
        viewHolder.itemView.setOnClickListener(new a(pluginBoardCallback, beeContent, this, i6, 1));
        itemViewResize(viewHolder);
    }

    public final void setItemWidth(int i6) {
        this.mWidth = i6;
        notifyDataSetChanged();
    }
}
