package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.os.PersistableBundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.honeyboard.plugins.board.PluginBoardCallback;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class MelonPluginHoneyboardAdapter extends PluginHoneyBoardAdapter {
    private boolean mIsGrid;
    private boolean mIsPreview;

    public static final class ViewHolder extends t2 {
        private View mContainer;
        private View mDivider;
        private ImageView mIcon;
        private TextView mSubTitle;
        private TextView mTitle;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(View view) {
            super(view);
            k.m(view, "v");
            View viewFindViewById = view.findViewById(R.id.icon);
            k.l(viewFindViewById, "v.findViewById(R.id.icon)");
            this.mIcon = (ImageView) viewFindViewById;
            View viewFindViewById2 = view.findViewById(R.id.title);
            k.l(viewFindViewById2, "v.findViewById(R.id.title)");
            this.mTitle = (TextView) viewFindViewById2;
            View viewFindViewById3 = view.findViewById(R.id.sub_title);
            k.l(viewFindViewById3, "v.findViewById(R.id.sub_title)");
            this.mSubTitle = (TextView) viewFindViewById3;
            View viewFindViewById4 = view.findViewById(R.id.divider);
            k.l(viewFindViewById4, "v.findViewById(R.id.divider)");
            this.mDivider = viewFindViewById4;
            View viewFindViewById5 = view.findViewById(R.id.container);
            k.l(viewFindViewById5, "v.findViewById(R.id.container)");
            this.mContainer = viewFindViewById5;
        }

        public final View getMContainer() {
            return this.mContainer;
        }

        public final View getMDivider() {
            return this.mDivider;
        }

        public final ImageView getMIcon() {
            return this.mIcon;
        }

        public final TextView getMSubTitle() {
            return this.mSubTitle;
        }

        public final TextView getMTitle() {
            return this.mTitle;
        }

        public final void setMContainer(View view) {
            k.m(view, "<set-?>");
            this.mContainer = view;
        }

        public final void setMDivider(View view) {
            k.m(view, "<set-?>");
            this.mDivider = view;
        }

        public final void setMIcon(ImageView imageView) {
            k.m(imageView, "<set-?>");
            this.mIcon = imageView;
        }

        public final void setMSubTitle(TextView textView) {
            k.m(textView, "<set-?>");
            this.mSubTitle = textView;
        }

        public final void setMTitle(TextView textView) {
            k.m(textView, "<set-?>");
            this.mTitle = textView;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public MelonPluginHoneyboardAdapter(Context context, PluginTheme pluginTheme) {
        super(context, pluginTheme);
        k.m(context, "context");
        k.m(pluginTheme, "pluginTheme");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$1(PluginBoardCallback pluginBoardCallback, BeeContent beeContent, MelonPluginHoneyboardAdapter melonPluginHoneyboardAdapter, int i6, View view) {
        String mobileDeepLink;
        k.m(beeContent, "$beeContent");
        k.m(melonPluginHoneyboardAdapter, "this$0");
        if (pluginBoardCallback != null) {
            MelonBeeContent melonBeeContent = (MelonBeeContent) beeContent;
            String category = melonBeeContent.getCategory();
            int iHashCode = category.hashCode();
            if (iHashCode == -1409097913) {
                mobileDeepLink = !category.equals(PluginHoneyBoardConstants.Melon.CONTENTS_CATEGORY_ARTIST) ? melonBeeContent.getMobileDeepLink() : com.honeyspace.ui.common.parser.a.k(beeContent.getPrimaryText(), ParserConstants.NEW_LINE, melonBeeContent.getMobileDeepLink());
            } else if (iHashCode != 3536149) {
                mobileDeepLink = beeContent.getPrimaryText() + " / " + beeContent.getSecondaryText() + ParserConstants.NEW_LINE + melonBeeContent.getMobileDeepLink();
            } else {
                mobileDeepLink = beeContent.getPrimaryText() + " / " + beeContent.getSecondaryText() + ParserConstants.NEW_LINE + melonBeeContent.getMobileDeepLink();
            }
            PersistableBundle persistableBundle = new PersistableBundle();
            persistableBundle.putBoolean(PluginBoardCallback.COMMIT_PARAM_NEED_NEW_LINE, true);
            pluginBoardCallback.commitText(mobileDeepLink, persistableBundle);
            melonPluginHoneyboardAdapter.collapseView(i6);
        }
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardInterface
    public t2 getCreatedViewHolder(ViewGroup viewGroup) {
        k.m(viewGroup, "viewGroup");
        View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.plugin_honeyboard_melon_item, viewGroup, false);
        k.l(viewInflate, "from(viewGroup.context)\n…n_item, viewGroup, false)");
        return new ViewHolder(viewInflate);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardInterface
    public void onBindViewHolder(t2 t2Var, int i6, BeeContent beeContent, PluginTheme pluginTheme, PluginBoardCallback pluginBoardCallback) {
        k.m(t2Var, "viewHolder");
        k.m(beeContent, "beeContent");
        k.m(pluginTheme, "pluginTheme");
        ViewHolder viewHolder = (ViewHolder) t2Var;
        viewHolder.getMIcon().setImageDrawable(null);
        viewHolder.getMTitle().setText(beeContent.getPrimaryText());
        viewHolder.getMSubTitle().setText(beeContent.getSecondaryText());
        pluginTheme.setMainTextColor(viewHolder.getMTitle());
        pluginTheme.setSubTextColor(viewHolder.getMSubTitle());
        viewHolder.itemView.setOnClickListener(new a(pluginBoardCallback, beeContent, this, i6, 2));
        PluginHoneyBoardAdapter.loadImage$default(this, viewHolder.getMIcon(), ((MelonBeeContent) beeContent).getIcon(), false, 4, null);
        if (this.mIsPreview && ((i6 == getItemCount() - 1 || this.mIsGrid) && i6 == getItemCount() - 2)) {
            viewHolder.getMDivider().setVisibility(4);
        } else {
            viewHolder.getMDivider().setVisibility(0);
        }
        pluginTheme.setDividerColor(viewHolder.getMDivider());
        if (this.mIsPreview) {
            viewHolder.getMContainer().setPadding(0, 0, 0, 0);
        } else {
            viewHolder.getMContainer().setPadding(viewHolder.itemView.getContext().getResources().getDimensionPixelOffset(R.dimen.plugin_honeyboard_melon_margin_start_end), 0, viewHolder.itemView.getContext().getResources().getDimensionPixelOffset(R.dimen.plugin_honeyboard_melon_margin_start_end), 0);
        }
    }

    public final void setIsGrid(boolean z2) {
        this.mIsGrid = z2;
    }

    public final void setIsPreview(boolean z2) {
        this.mIsPreview = z2;
    }
}
