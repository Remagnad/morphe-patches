package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.net.Uri;
import android.os.PersistableBundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.recyclerview.widget.t2;
import com.honeyspace.search.plugin.honeyboard.imageloader.UriLoaderIcon;
import com.samsung.android.honeyboard.plugins.board.PluginBoardCallback;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class NetflixPluginHoneyBoardAdapter extends PluginHoneyBoardAdapter {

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
    public NetflixPluginHoneyBoardAdapter(Context context) {
        super(context);
        k.m(context, "context");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$3(PluginBoardCallback pluginBoardCallback, BeeContent beeContent, NetflixPluginHoneyBoardAdapter netflixPluginHoneyBoardAdapter, int i6, View view) {
        k.m(beeContent, "$beeContent");
        k.m(netflixPluginHoneyBoardAdapter, "this$0");
        if (pluginBoardCallback != null) {
            String link = TextUtils.isEmpty(beeContent.getPrimaryText()) ? ((NetflixBeeContent) beeContent).getLink() : com.honeyspace.ui.common.parser.a.k(beeContent.getPrimaryText(), "\n ", ((NetflixBeeContent) beeContent).getLink());
            PersistableBundle persistableBundle = new PersistableBundle();
            persistableBundle.putBoolean(PluginBoardCallback.COMMIT_PARAM_NEED_NEW_LINE, true);
            pluginBoardCallback.commitText(link, persistableBundle);
            netflixPluginHoneyBoardAdapter.collapseView(i6);
        }
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardInterface
    public t2 getCreatedViewHolder(ViewGroup viewGroup) {
        k.m(viewGroup, "viewGroup");
        View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.plugin_honeyboard_netflix_item, viewGroup, false);
        k.l(viewInflate, "this");
        return new ViewHolder(viewInflate);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardInterface
    public void onBindViewHolder(t2 t2Var, int i6, BeeContent beeContent, PluginTheme pluginTheme, PluginBoardCallback pluginBoardCallback) {
        Uri uri;
        k.m(t2Var, "viewHolder");
        k.m(beeContent, "beeContent");
        k.m(pluginTheme, "pluginTheme");
        ViewHolder viewHolder = (ViewHolder) t2Var;
        viewHolder.getMImageView().setImageDrawable(null);
        viewHolder.itemView.setVisibility(0);
        viewHolder.itemView.setOnClickListener(new a(pluginBoardCallback, beeContent, this, i6, 3));
        if ((beeContent instanceof NetflixBeeContent) && (uri = beeContent.getUri()) != null) {
            PluginHoneyBoardAdapter.loadImage$default(this, viewHolder.getMImageView(), new UriLoaderIcon(uri, null), false, 4, null);
        }
    }
}
