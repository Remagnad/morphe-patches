package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.view.View;
import androidx.recyclerview.widget.GridLayoutManager;
import c9.h;
import c9.i0;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.gtscell.GtsCellProvider;
import com.samsung.android.honeyboard.plugins.annotations.Requirements;
import com.samsung.android.honeyboard.plugins.annotations.Requires;
import com.samsung.android.honeyboard.plugins.board.PluginBeeCallback;
import com.samsung.android.honeyboard.plugins.board.PluginBoardCallback;
import com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard;
import com.samsung.android.honeyboard.plugins.board.PluginSearchCallback;
import com.sec.android.app.launcher.R;
import g9.f0;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
@Requirements({@Requires(target = PluginHoneyBoard.class, version = 3), @Requires(target = PluginBeeCallback.class, version = 1), @Requires(target = PluginBoardCallback.class, version = 1), @Requires(target = PluginSearchCallback.class, version = 1)})
public final class ContactsPluginHoneyBoard extends BasePluginHoneyBoard implements LogTag {
    private ContactsPluginHoneyBoardAdapter mAdapter;
    private GridLayoutManager mGridLayoutManager;

    private final int getSpanSize() {
        if (isFloating() || isPortrait()) {
            Context pluginContext = getPluginContext();
            k.j(pluginContext);
            return pluginContext.getResources().getInteger(R.integer.plugin_honeyboard_contacts_span_size);
        }
        Context pluginContext2 = getPluginContext();
        k.j(pluginContext2);
        return pluginContext2.getResources().getInteger(R.integer.plugin_honeyboard_contacts_span_size_land);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard
    public int getPreviewContentsLimit() {
        if (isFloating() || isPortrait()) {
            Context pluginContext = getPluginContext();
            k.j(pluginContext);
            return pluginContext.getResources().getInteger(R.integer.plugin_honeyboard_contacts_preview_count);
        }
        Context pluginContext2 = getPluginContext();
        k.j(pluginContext2);
        return pluginContext2.getResources().getInteger(R.integer.plugin_honeyboard_contacts_preview_count_land);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return "ContactsPluginHoneyBoard";
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard
    public View makeBoardView(final View view, String str, final boolean z2, int i6, final PluginSearchCallback pluginSearchCallback) {
        k.m(view, "boardView");
        k.m(str, "keyword");
        LogTagBuildersKt.info(this, "makeBoardView");
        final Context pluginContext = getPluginContext();
        if (pluginContext != null) {
            GridLayoutManager gridLayoutManager = new GridLayoutManager(getSpanSize());
            this.mGridLayoutManager = gridLayoutManager;
            setLayoutManager(gridLayoutManager);
            Context kBDContext = getKBDContext();
            PluginTheme pluginCommonTheme = (kBDContext == null || !isOpenTheme()) ? new PluginCommonTheme() : new PluginOpenTheme(kBDContext);
            ContactsPluginHoneyBoardAdapter contactsPluginHoneyBoardAdapter = new ContactsPluginHoneyBoardAdapter(pluginContext, pluginCommonTheme);
            contactsPluginHoneyBoardAdapter.setPluginCallback(getBoardCallback());
            contactsPluginHoneyBoardAdapter.setIsPreview(z2);
            contactsPluginHoneyBoardAdapter.setIsGrid(getSpanSize() > 1);
            setAdapter(contactsPluginHoneyBoardAdapter);
            this.mAdapter = contactsPluginHoneyBoardAdapter;
            f0 contactsEngine = new PluginHoneyBoardDataListManager(pluginContext).getContactsEngine(str);
            if (contactsEngine != null) {
                startSearch(contactsEngine, str, z2, i6, new BasePluginHoneyBoard.SearchCallback() { // from class: com.honeyspace.search.plugin.honeyboard.ContactsPluginHoneyBoard$makeBoardView$1$2$callback$1
                    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
                    public String getNoResultStr(boolean z3) {
                        if (z3) {
                            LogTagBuildersKt.info(this.this$0, GtsCellProvider.EXTRA_TIMEOUT);
                            return pluginContext.getString(R.string.plugin_honeyboard_contacts_search_fail);
                        }
                        LogTagBuildersKt.info(this.this$0, "noResult");
                        return pluginContext.getString(R.string.plugin_honeyboard_no_result);
                    }

                    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
                    public BeeContent makeBeeContent(i0 i0Var) {
                        k.m(i0Var, "content");
                        h hVar = i0Var instanceof h ? (h) i0Var : null;
                        if (hVar != null) {
                            return new ContactsBeeContent(hVar);
                        }
                        return null;
                    }

                    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
                    public void onSearchFinished() {
                        ContactsPluginHoneyBoardAdapter contactsPluginHoneyBoardAdapter2 = this.this$0.mAdapter;
                        if (contactsPluginHoneyBoardAdapter2 != null) {
                            ContactsPluginHoneyBoard contactsPluginHoneyBoard = this.this$0;
                            boolean z3 = z2;
                            PluginSearchCallback pluginSearchCallback2 = pluginSearchCallback;
                            View view2 = view;
                            LogTagBuildersKt.info(contactsPluginHoneyBoard, "onSearchFinished");
                            if (!z3 || contactsPluginHoneyBoardAdapter2.getItemCount() <= 0) {
                                return;
                            }
                            LogTagBuildersKt.info(contactsPluginHoneyBoard, "onSearchFinished responseSearchPreview");
                            if (pluginSearchCallback2 != null) {
                                pluginSearchCallback2.responseSearchPreview(view2, null);
                            }
                        }
                    }

                    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
                    public void onSearchResult(List<? extends BeeContent> list) {
                        k.m(list, "list");
                        LogTagBuildersKt.info(this.this$0, "onSearchResult : " + list.size());
                        ContactsPluginHoneyBoardAdapter contactsPluginHoneyBoardAdapter2 = this.this$0.mAdapter;
                        if (contactsPluginHoneyBoardAdapter2 != null) {
                            contactsPluginHoneyBoardAdapter2.setItems(list);
                        }
                    }
                });
            }
        }
        return view;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard
    public void updateLayout() {
        if (this.mGridLayoutManager == null || this.mAdapter == null) {
            return;
        }
        int spanSize = getSpanSize();
        GridLayoutManager gridLayoutManager = this.mGridLayoutManager;
        if (gridLayoutManager != null) {
            gridLayoutManager.w1(spanSize);
        }
        ContactsPluginHoneyBoardAdapter contactsPluginHoneyBoardAdapter = this.mAdapter;
        if (contactsPluginHoneyBoardAdapter != null) {
            contactsPluginHoneyBoardAdapter.setIsGrid(spanSize > 1);
        }
    }
}
