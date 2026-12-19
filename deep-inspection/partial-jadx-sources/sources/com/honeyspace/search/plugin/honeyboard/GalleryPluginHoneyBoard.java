package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.util.Size;
import android.util.TypedValue;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import androidx.recyclerview.widget.GridLayoutManager;
import c9.i0;
import c9.l;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.honeyboard.plugins.annotations.Requirements;
import com.samsung.android.honeyboard.plugins.annotations.Requires;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import com.samsung.android.honeyboard.plugins.board.PluginBeeCallback;
import com.samsung.android.honeyboard.plugins.board.PluginBoardCallback;
import com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard;
import com.samsung.android.honeyboard.plugins.board.PluginSearchCallback;
import com.samsung.android.honeyboard.plugins.config.HoneyBoardConfigCompat;
import com.sec.android.app.launcher.R;
import g9.f0;
import gi.k;
import java.util.List;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@Requirements({@Requires(target = PluginHoneyBoard.class, version = 3), @Requires(target = PluginBeeCallback.class, version = 1), @Requires(target = PluginBoardCallback.class, version = 1), @Requires(target = PluginSearchCallback.class, version = 1)})
public final class GalleryPluginHoneyBoard extends BasePluginHoneyBoard implements LogTag {
    private GalleryPluginHoneyBoardAdapter mAdapter;
    private Size mBoardSize = new Size(0, 0);
    private boolean mIsDimmed;
    private boolean mIsPreview;
    private GridLayoutManager mLayoutManager;

    private final int getSpanSize() {
        if (isFloating() || isPortrait()) {
            Context pluginContext = getPluginContext();
            k.j(pluginContext);
            return pluginContext.getResources().getInteger(R.integer.plugin_honeyboard_gallery_span_size);
        }
        Context pluginContext2 = getPluginContext();
        k.j(pluginContext2);
        return pluginContext2.getResources().getInteger(R.integer.plugin_honeyboard_gallery_span_size_land);
    }

    private final boolean isReadMediaPermissionGranted(Context context) {
        return context.checkSelfPermission("android.permission.READ_MEDIA_IMAGES") == 0 && context.checkSelfPermission("android.permission.READ_MEDIA_VIDEO") == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void makeBoardView$lambda$6$lambda$5$lambda$4(GalleryPluginHoneyBoard galleryPluginHoneyBoard, View view) {
        k.m(galleryPluginHoneyBoard, "this$0");
        PluginBoardCallback boardCallback = galleryPluginHoneyBoard.getBoardCallback();
        if (boardCallback == null || galleryPluginHoneyBoard.isReadMediaPermissionGranted(boardCallback)) {
            return;
        }
        boardCallback.switchToDefaultBoard();
    }

    private final void requestSearch(final Context context, final View view, String str, final boolean z2, int i6, final PluginSearchCallback pluginSearchCallback) {
        n nVar;
        LogTagBuildersKt.info(this, "requestSearch");
        PluginHoneyBoardDataListManager pluginHoneyBoardDataListManager = new PluginHoneyBoardDataListManager(context);
        BasePluginHoneyBoard.SearchCallback searchCallback = new BasePluginHoneyBoard.SearchCallback() { // from class: com.honeyspace.search.plugin.honeyboard.GalleryPluginHoneyBoard$requestSearch$callback$1
            @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
            public String getNoResultStr(boolean z3) {
                LogTagBuildersKt.info(this.this$0, "getNoResultStr " + z3);
                String string = context.getString(R.string.plugin_honeyboard_no_result);
                k.l(string, "context.getString(R.stri…gin_honeyboard_no_result)");
                return string;
            }

            @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
            public BeeContent makeBeeContent(i0 i0Var) {
                k.m(i0Var, "content");
                LogTagBuildersKt.info(this.this$0, "makeBeeContent");
                l lVar = i0Var instanceof l ? (l) i0Var : null;
                if (lVar != null) {
                    return new GalleryBeeContent(lVar);
                }
                return null;
            }

            @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
            public void onSearchFinished() {
                LogTagBuildersKt.info(this.this$0, "onSearchFinished");
                GalleryPluginHoneyBoardAdapter galleryPluginHoneyBoardAdapter = this.this$0.mAdapter;
                if (galleryPluginHoneyBoardAdapter != null) {
                    boolean z3 = z2;
                    PluginSearchCallback pluginSearchCallback2 = pluginSearchCallback;
                    View view2 = view;
                    if (!z3 || galleryPluginHoneyBoardAdapter.getItemCount() <= 0 || pluginSearchCallback2 == null) {
                        return;
                    }
                    pluginSearchCallback2.responseSearchPreview(view2, null);
                }
            }

            @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard.SearchCallback
            public void onSearchResult(List<? extends BeeContent> list) {
                k.m(list, "list");
                LogTagBuildersKt.info(this.this$0, "onSearchResult - " + list.size());
                GalleryPluginHoneyBoardAdapter galleryPluginHoneyBoardAdapter = this.this$0.mAdapter;
                if (galleryPluginHoneyBoardAdapter != null) {
                    galleryPluginHoneyBoardAdapter.setItems(list);
                }
            }
        };
        f0 galleryEngine = pluginHoneyBoardDataListManager.getGalleryEngine(str);
        if (galleryEngine != null) {
            startSearch(galleryEngine, str, z2, i6, searchCallback);
            nVar = n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            LogTagBuildersKt.info(this, "engine null");
        }
    }

    private final void updateItemWidthAndPadding(Context context, Size size, int i6, boolean z2) {
        int dimensionPixelSize = context.getResources().getDimensionPixelSize((isPortrait() || isFloating()) ? R.dimen.plugin_honeyboard_gallery_padding_top : R.dimen.plugin_honeyboard_gallery_padding_top_land);
        int dimensionPixelSize2 = context.getResources().getDimensionPixelSize((isPortrait() || isFloating()) ? R.dimen.plugin_honeyboard_gallery_padding_bottom : R.dimen.plugin_honeyboard_gallery_padding_bottom_land);
        int dimensionPixelSize3 = context.getResources().getDimensionPixelSize((isPortrait() || isFloating()) ? R.dimen.plugin_honeyboard_gallery_padding_start : R.dimen.plugin_honeyboard_gallery_padding_start_land);
        int dimensionPixelSize4 = context.getResources().getDimensionPixelSize((isPortrait() || isFloating()) ? R.dimen.plugin_honeyboard_gallery_padding_end : R.dimen.plugin_honeyboard_gallery_padding_end_land);
        int width = (size.getWidth() - (dimensionPixelSize3 + dimensionPixelSize4)) / ((i6 - 1) + (i6 * 8));
        if (z2) {
            setPaddingToRecyclerView(0, 0, 0, 0);
        } else {
            int i10 = width / 2;
            setPaddingToRecyclerView(dimensionPixelSize3 - i10, dimensionPixelSize - i10, dimensionPixelSize4 - i10, dimensionPixelSize2 - i10);
        }
        GalleryPluginHoneyBoardAdapter galleryPluginHoneyBoardAdapter = this.mAdapter;
        if (galleryPluginHoneyBoardAdapter != null) {
            galleryPluginHoneyBoardAdapter.setItemWidth(width * 8);
        }
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard, com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard
    public int getBeeVisibility() {
        return this.mIsDimmed ? 2 : 0;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard, com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard
    public View getBoardView(BoardRequestInfo boardRequestInfo) {
        k.m(boardRequestInfo, "boardRequestInfo");
        Size boardSize = boardRequestInfo.getBoardSize();
        k.l(boardSize, "boardRequestInfo.boardSize");
        this.mBoardSize = boardSize;
        this.mIsPreview = false;
        return super.getBoardView(boardRequestInfo);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard
    public int getPreviewContentsLimit() {
        if (isFloating() || isPortrait()) {
            Context pluginContext = getPluginContext();
            k.j(pluginContext);
            return pluginContext.getResources().getInteger(R.integer.plugin_honeyboard_gallery_preview_count);
        }
        Context pluginContext2 = getPluginContext();
        k.j(pluginContext2);
        return pluginContext2.getResources().getInteger(R.integer.plugin_honeyboard_gallery_preview_count_land);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return "GalleryPluginHoneyBoard";
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard
    public View makeBoardView(View view, String str, boolean z2, int i6, PluginSearchCallback pluginSearchCallback) {
        Button button;
        TextView textView;
        k.m(view, "boardView");
        k.m(str, "keyword");
        LogTagBuildersKt.info(this, "makeBoardView");
        Context pluginContext = getPluginContext();
        if (pluginContext != null) {
            GalleryPluginHoneyBoardAdapter galleryPluginHoneyBoardAdapter = new GalleryPluginHoneyBoardAdapter(pluginContext);
            galleryPluginHoneyBoardAdapter.setPluginCallback(getBoardCallback());
            setAdapter(galleryPluginHoneyBoardAdapter);
            this.mAdapter = galleryPluginHoneyBoardAdapter;
            int spanSize = getSpanSize();
            GridLayoutManager gridLayoutManager = new GridLayoutManager(spanSize);
            this.mLayoutManager = gridLayoutManager;
            setLayoutManager(gridLayoutManager);
            updateItemWidthAndPadding(pluginContext, this.mBoardSize, spanSize, z2);
            if (isReadMediaPermissionGranted(pluginContext)) {
                requestSearch(pluginContext, view, str, z2, getPreviewContentsLimit(), pluginSearchCallback);
            } else {
                Context kBDContext = getKBDContext();
                PluginTheme pluginCommonTheme = (kBDContext == null || !isOpenTheme()) ? new PluginCommonTheme() : new PluginOpenTheme(kBDContext);
                View notiContainer = getNotiContainer();
                if (notiContainer != null && (textView = (TextView) notiContainer.findViewById(R.id.noti_desc)) != null) {
                    textView.setText(pluginContext.getString(R.string.plugin_honeyboard_gallery_notification_message, pluginContext.getString(R.string.plugin_honeyboard_gallery)));
                }
                View notiContainer2 = getNotiContainer();
                if (notiContainer2 != null && (button = (Button) notiContainer2.findViewById(R.id.button)) != null) {
                    button.setText(R.string.plugin_honeyboard_gallery_notification_btn_continue);
                    button.setOnClickListener(new e2.a(9, this));
                    pluginCommonTheme.setButtonStyle(pluginContext, button);
                    TypedValue typedValue = new TypedValue();
                    pluginContext.getResources().getValue(R.dimen.plugin_honeyboard_melon_noti_btn_max_width_ratio, typedValue, true);
                    button.setMaxWidth((int) (this.mBoardSize.getWidth() * typedValue.getFloat()));
                }
                updateResultView(3);
                if (z2 && pluginSearchCallback != null) {
                    pluginSearchCallback.responseSearchPreview(view, null);
                }
            }
        }
        return view;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard, com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard
    public boolean requestSearchPreview(BoardRequestInfo boardRequestInfo, PluginSearchCallback pluginSearchCallback) {
        k.m(boardRequestInfo, "boardRequestInfo");
        k.m(pluginSearchCallback, "pluginSearchCallback");
        Size boardSize = boardRequestInfo.getBoardSize();
        k.l(boardSize, "boardRequestInfo.boardSize");
        this.mBoardSize = boardSize;
        this.mIsPreview = true;
        return super.requestSearchPreview(boardRequestInfo, pluginSearchCallback);
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard
    public void updateLayout() {
        if (this.mLayoutManager == null || this.mAdapter == null) {
            return;
        }
        int spanSize = getSpanSize();
        GridLayoutManager gridLayoutManager = this.mLayoutManager;
        if (gridLayoutManager != null) {
            gridLayoutManager.w1(spanSize);
        }
        Context pluginContext = getPluginContext();
        if (pluginContext != null) {
            updateItemWidthAndPadding(pluginContext, this.mBoardSize, spanSize, this.mIsPreview);
        }
    }

    @Override // com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard, com.samsung.android.honeyboard.plugins.board.PluginHoneyBoard
    public void updateState(String str) {
        k.m(str, "configData");
        super.updateState(str);
        this.mIsDimmed = !PluginHoneyBoardUtils.isImageSupported(HoneyBoardConfigCompat.getConfiguration(str).getEditorContentType());
    }

    private final boolean isReadMediaPermissionGranted(PluginBoardCallback pluginBoardCallback) {
        return pluginBoardCallback.checkPermissions("android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO");
    }
}
