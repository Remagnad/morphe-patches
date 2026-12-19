package zj;

/* JADX INFO: loaded from: classes2.dex */
public interface a {
    void collapseTray(int i6);

    void expandTray();

    int getEdgeArea();

    int getUiState();

    void hidePanelView(String str);

    void requestStartListeningIfNeeds();

    void setAlphaSettingView(float f10);

    void setCollapseWindow(int i6);

    void setFullScreenNavigationBar(boolean z2);

    void setMarginSettingView(int i6);

    void setPanelViewVisible(String str);

    void setScreenState(String str);

    void setVisibilitySettingView(int i6);

    void showPanelView(String str);

    void startResizePanelViewDown(String str);

    void stopResizePanelViewDown(String str);
}
