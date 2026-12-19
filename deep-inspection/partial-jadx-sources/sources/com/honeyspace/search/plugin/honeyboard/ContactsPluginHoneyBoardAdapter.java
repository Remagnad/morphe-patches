package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.net.Uri;
import android.os.PersistableBundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.search.plugin.honeyboard.imageloader.CircleLoaderIcon;
import com.honeyspace.search.plugin.honeyboard.imageloader.UriLoaderIcon;
import com.samsung.android.honeyboard.plugins.board.PluginBoardCallback;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class ContactsPluginHoneyBoardAdapter extends PluginHoneyBoardAdapter {
    private boolean mIsGrid;
    private boolean mIsPreview;

    public static final class ViewHolder extends t2 {
        private View mContainer;
        private View mDivider;
        private ImageView mIcon;
        private TextView mName;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ViewHolder(View view) {
            super(view);
            k.m(view, "v");
            View viewFindViewById = view.findViewById(R.id.contact_icon);
            k.l(viewFindViewById, "v.findViewById(R.id.contact_icon)");
            this.mIcon = (ImageView) viewFindViewById;
            View viewFindViewById2 = view.findViewById(R.id.contact_name);
            k.l(viewFindViewById2, "v.findViewById(R.id.contact_name)");
            this.mName = (TextView) viewFindViewById2;
            View viewFindViewById3 = view.findViewById(R.id.divider);
            k.l(viewFindViewById3, "v.findViewById(R.id.divider)");
            this.mDivider = viewFindViewById3;
            View viewFindViewById4 = view.findViewById(R.id.container);
            k.l(viewFindViewById4, "v.findViewById(R.id.container)");
            this.mContainer = viewFindViewById4;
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

        public final TextView getMName() {
            return this.mName;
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

        public final void setMName(TextView textView) {
            k.m(textView, "<set-?>");
            this.mName = textView;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ContactsPluginHoneyBoardAdapter(Context context, PluginTheme pluginTheme) {
        super(context, pluginTheme);
        k.m(context, "context");
        k.m(pluginTheme, "pluginTheme");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onBindViewHolder$lambda$1(PluginBoardCallback pluginBoardCallback, BeeContent beeContent, ContactsPluginHoneyBoardAdapter contactsPluginHoneyBoardAdapter, int i6, View view) {
        k.m(beeContent, "$beeContent");
        k.m(contactsPluginHoneyBoardAdapter, "this$0");
        if (pluginBoardCallback != null) {
            String strK = !TextUtils.isEmpty(beeContent.getSecondaryText()) ? com.honeyspace.ui.common.parser.a.k(beeContent.getPrimaryText(), ParserConstants.NEW_LINE, beeContent.getSecondaryText()) : beeContent.getPrimaryText();
            PersistableBundle persistableBundle = new PersistableBundle();
            persistableBundle.putBoolean(PluginBoardCallback.COMMIT_PARAM_NEED_NEW_LINE, true);
            pluginBoardCallback.commitText(strK, persistableBundle);
            contactsPluginHoneyBoardAdapter.collapseView(i6);
        }
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardInterface
    public t2 getCreatedViewHolder(ViewGroup viewGroup) {
        k.m(viewGroup, "viewGroup");
        View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.plugin_honeyboard_contacts_item, viewGroup, false);
        k.l(viewInflate, "from(viewGroup.context)\n…s_item, viewGroup, false)");
        return new ViewHolder(viewInflate);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardInterface
    public void onBindViewHolder(t2 t2Var, int i6, BeeContent beeContent, PluginTheme pluginTheme, PluginBoardCallback pluginBoardCallback) {
        k.m(t2Var, "viewHolder");
        k.m(beeContent, "beeContent");
        k.m(pluginTheme, "pluginTheme");
        ViewHolder viewHolder = (ViewHolder) t2Var;
        viewHolder.getMName().setText(beeContent.getPrimaryText());
        pluginTheme.setMainTextColor(viewHolder.getMName());
        viewHolder.itemView.setOnClickListener(new a(pluginBoardCallback, beeContent, this, i6, 0));
        Uri uri = beeContent.getUri();
        if (uri != null) {
            PluginHoneyBoardAdapter.loadImage$default(this, viewHolder.getMIcon(), new CircleLoaderIcon(new UriLoaderIcon(uri, null)), false, 4, null);
        }
        if (this.mIsPreview && ((i6 == getItemCount() - 1 || this.mIsGrid) && i6 == getItemCount() - 2)) {
            viewHolder.getMDivider().setVisibility(4);
        } else {
            viewHolder.getMDivider().setVisibility(0);
        }
        pluginTheme.setDividerColor(viewHolder.getMDivider());
        if (this.mIsPreview) {
            viewHolder.getMContainer().setPadding(0, 0, 0, 0);
        } else {
            viewHolder.getMContainer().setPadding(viewHolder.itemView.getContext().getResources().getDimensionPixelOffset(R.dimen.plugin_honeyboard_contacts_margin_start_end), 0, viewHolder.itemView.getContext().getResources().getDimensionPixelOffset(R.dimen.plugin_honeyboard_contacts_margin_start_end), 0);
        }
    }

    public final void setIsGrid(boolean z2) {
        this.mIsGrid = z2;
    }

    public final void setIsPreview(boolean z2) {
        this.mIsPreview = z2;
    }
}
