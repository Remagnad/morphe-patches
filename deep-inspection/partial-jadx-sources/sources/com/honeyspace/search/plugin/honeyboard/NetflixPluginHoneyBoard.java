package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.view.View;
import androidx.recyclerview.widget.GridLayoutManager;
import c9.i0;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.search.plugin.honeyboard.datamodel.BeeSearchableManager;
import com.samsung.android.honeyboard.plugins.annotations.Requirements;
import com.samsung.android.honeyboard.plugins.annotations.Requires;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import com.samsung.android.honeyboard.plugins.board.PluginBeeCallback;
import com.samsung.android.honeyboard.plugins.board.PluginBoardCallback;
import com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard;
import com.samsung.android.honeyboard.plugins.board.PluginSearchCallback;
import com.sec.android.app.launcher.R;
import f9.l0;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
@Requirements({@Requires(target = PluginHoneyBoard.class, version = 3), @Requires(target = PluginBeeCallback.class, version = 1), @Requires(target = PluginBoardCallback.class, version = 1), @Requires(target = PluginSearchCallback.class, version = 1)})
public final class NetflixPluginHoneyBoard extends BasePluginHoneyBoard implements LogTag {
    private GridLayoutManager layoutManager;
    private NetflixPluginHoneyBoardAdapter mAdapter;
    private l0 netflixManager;

    private final int getSpanSize() {
        if (isFloating() || isPortrait()) {
            Context pluginContext = getPluginContext();
            k.j(pluginContext);
            return pluginContext.getResources().getInteger(R.integer.plugin_honeyboard_netflix_span_size);
        }
        Context pluginContext2 = getPluginContext();
        k.j(pluginContext2);
        return pluginContext2.getResources().getInteger(R.integer.plugin_honeyboard_netflix_span_size_land);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard, com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard
    public int getBeeVisibility() {
        Context pluginContext = getPluginContext();
        if (pluginContext != null) {
            Integer num = new BeeSearchableManager(pluginContext).getActiveSearchableFor("com.netflix.mediaclient") != null ? 0 : null;
            if (num != null) {
                return num.intValue();
            }
        }
        return 1;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard
    public int getPreviewContentsLimit() {
        if (isFloating() || isPortrait()) {
            Context pluginContext = getPluginContext();
            k.j(pluginContext);
            return pluginContext.getResources().getInteger(R.integer.plugin_honeyboard_netflix_preview_count);
        }
        Context pluginContext2 = getPluginContext();
        k.j(pluginContext2);
        return pluginContext2.getResources().getInteger(R.integer.plugin_honeyboard_netflix_preview_count_land);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return "NetflixPluginHoneyBoard";
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard
    public View makeBoardView(final View view, String str, final boolean z2, int i6, final PluginSearchCallback pluginSearchCallback) {
        k.m(view, "boardView");
        k.m(str, "keyword");
        LogTagBuildersKt.info(this, "makeBoardView");
        final Context pluginContext = getPluginContext();
        if (pluginContext != null) {
            NetflixPluginHoneyBoardAdapter netflixPluginHoneyBoardAdapter = new NetflixPluginHoneyBoardAdapter(pluginContext);
            netflixPluginHoneyBoardAdapter.setPluginCallback(getBoardCallback());
            GridLayoutManager gridLayoutManager = new GridLayoutManager(getSpanSize());
            this.layoutManager = gridLayoutManager;
            setLayoutManager(gridLayoutManager);
            setAdapter(netflixPluginHoneyBoardAdapter);
            this.mAdapter = netflixPluginHoneyBoardAdapter;
            setPaddingToRecyclerView(pluginContext.getResources().getDimensionPixelSize(R.dimen.plugin_honeyboard_netflix_padding_start_end), pluginContext.getResources().getDimensionPixelSize(R.dimen.plugin_honeyboard_netflix_padding_top_bottom), pluginContext.getResources().getDimensionPixelSize(R.dimen.plugin_honeyboard_netflix_padding_start_end), pluginContext.getResources().getDimensionPixelSize(R.dimen.plugin_honeyboard_netflix_padding_top_bottom));
            PluginHoneyBoardDataListManager pluginHoneyBoardDataListManager = new PluginHoneyBoardDataListManager(pluginContext);
            super.startSearch(pluginHoneyBoardDataListManager.getNetflixEngine(str), str, z2, i6, new BasePluginHoneyBoard.SearchCallback() { // from class: com.honeyspace.search.plugin.honeyboard.NetflixPluginHoneyBoard$makeBoardView$1$callback$1
                @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
                public String getNoResultStr(boolean z3) {
                    LogTagBuildersKt.info(this.this$0, "getNoResultStr - " + z3);
                    if (!z3) {
                        String string = pluginContext.getString(R.string.plugin_honeyboard_no_result);
                        k.l(string, "{\n                      …lt)\n                    }");
                        return string;
                    }
                    Context context = pluginContext;
                    String string2 = context.getString(R.string.plugin_honeyboard_ps_search_fail, context.getString(R.string.plugin_honeyboard_netflix));
                    k.l(string2, "{\n                      …  )\n                    }");
                    return string2;
                }

                @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
                public BeeContent makeBeeContent(i0 i0Var) {
                    String dataString;
                    k.m(i0Var, "content");
                    LogTagBuildersKt.info(this.this$0, "makeBeeContent");
                    String strD = i0Var.d();
                    Intent intent = i0Var.f4212i;
                    if (intent == null || (dataString = intent.getDataString()) == null) {
                        dataString = "";
                    }
                    Uri uri = i0Var.f4210g;
                    if (uri == null) {
                        uri = Uri.EMPTY;
                    }
                    k.l(uri, "content.iconUri ?: Uri.EMPTY");
                    return new NetflixBeeContent(strD, dataString, uri);
                }

                @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
                public void onSearchFinished() {
                    LogTagBuildersKt.info(this.this$0, "onSearchFinished - " + z2);
                    if (z2) {
                        NetflixPluginHoneyBoardAdapter netflixPluginHoneyBoardAdapter2 = this.this$0.mAdapter;
                        if (netflixPluginHoneyBoardAdapter2 != null) {
                            NetflixPluginHoneyBoard netflixPluginHoneyBoard = this.this$0;
                            Context context = pluginContext;
                            PluginSearchCallback pluginSearchCallback2 = pluginSearchCallback;
                            View view2 = view;
                            LogTagBuildersKt.info(netflixPluginHoneyBoard, "onSearchFinished - " + netflixPluginHoneyBoardAdapter2.getItemCount());
                            if (netflixPluginHoneyBoardAdapter2.getItemCount() > 0) {
                                int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.plugin_honeyboard_netflix_item_gap) * (-1);
                                netflixPluginHoneyBoard.setPaddingToRecyclerView(dimensionPixelSize, dimensionPixelSize, dimensionPixelSize, dimensionPixelSize);
                                if (pluginSearchCallback2 != null) {
                                    pluginSearchCallback2.responseSearchPreview(view2, null);
                                }
                            }
                        }
                        l0 l0Var = this.this$0.netflixManager;
                        if (l0Var != null) {
                            l0Var.d();
                        }
                    }
                }

                @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
                public void onSearchResult(List<? extends BeeContent> list) {
                    k.m(list, "list");
                    LogTagBuildersKt.info(this.this$0, "onSearchResult - " + list.size());
                    NetflixPluginHoneyBoardAdapter netflixPluginHoneyBoardAdapter2 = this.this$0.mAdapter;
                    if (netflixPluginHoneyBoardAdapter2 != null) {
                        netflixPluginHoneyBoardAdapter2.setItems(list);
                    }
                }
            });
        }
        return view;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard, com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard
    public void onBind() {
        super.onBind();
        l0 l0Var = this.netflixManager;
        if (l0Var != null) {
            l0Var.a();
        }
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard, com.samsung.android.honeyboard.plugins.Plugin
    public void onCreate(Context context, Context context2) {
        k.m(context, "kbdContext");
        k.m(context2, "pluginContext");
        super.onCreate(context, context2);
        this.netflixManager = new l0(context2);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard, com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard
    public void onUnbind() {
        super.onUnbind();
        l0 l0Var = this.netflixManager;
        if (l0Var != null) {
            l0Var.d();
        }
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard, com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard
    public boolean requestSearchPreview(BoardRequestInfo boardRequestInfo, PluginSearchCallback pluginSearchCallback) {
        k.m(boardRequestInfo, "boardRequestInfo");
        k.m(pluginSearchCallback, "pluginSearchCallback");
        l0 l0Var = this.netflixManager;
        if (l0Var != null) {
            l0Var.a();
        }
        return super.requestSearchPreview(boardRequestInfo, pluginSearchCallback);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard
    public void updateLayout() {
        GridLayoutManager gridLayoutManager = this.layoutManager;
        if (gridLayoutManager == null) {
            return;
        }
        gridLayoutManager.w1(getSpanSize());
    }
}
