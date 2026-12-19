package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.util.AttributeSet;
import android.view.inputmethod.InputMethodManager;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.R;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionTitle extends LinearLayout {
    private boolean dockedTaskbar;
    private QuickOptionTitleEditText folderTitleText;
    private PopupAnchorInfo itemInfo;
    private String itemLabel;
    private final QuickOptionLayoutInfo layoutInfo;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public QuickOptionTitle(Context context) {
        this(context, null, 0, 6, null);
        k.m(context, "context");
    }

    private final String getTitle() {
        PopupAnchorInfo popupAnchorInfo = this.itemInfo;
        if (popupAnchorInfo == null) {
            k.Z("itemInfo");
            throw null;
        }
        if (!(popupAnchorInfo.getItemInfo() instanceof IconItem)) {
            String str = this.itemLabel;
            return str == null ? "" : str;
        }
        PopupAnchorInfo popupAnchorInfo2 = this.itemInfo;
        if (popupAnchorInfo2 == null) {
            k.Z("itemInfo");
            throw null;
        }
        BaseItem itemInfo = popupAnchorInfo2.getItemInfo();
        k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
        String strValueOf = String.valueOf(((IconItem) itemInfo).getLabel().getValue());
        PopupAnchorInfo popupAnchorInfo3 = this.itemInfo;
        if (popupAnchorInfo3 == null) {
            k.Z("itemInfo");
            throw null;
        }
        if (popupAnchorInfo3.isFolderItem()) {
            if (strValueOf.length() == 0) {
                strValueOf = getContext().getResources().getString(R.string.folder_name_hint);
            }
        }
        k.l(strValueOf, "{\n                    va…      }\n                }");
        return strValueOf;
    }

    private final void initFolderTitleView(boolean z2) {
        QuickOptionTitleEditText quickOptionTitleEditText = (QuickOptionTitleEditText) findViewById(R.id.quickoption_folder_title_text);
        quickOptionTitleEditText.setDockedTaskbar(z2);
        settingTextView(quickOptionTitleEditText);
        PopupAnchorInfo popupAnchorInfo = this.itemInfo;
        if (popupAnchorInfo == null) {
            k.Z("itemInfo");
            throw null;
        }
        quickOptionTitleEditText.setItemInfo(popupAnchorInfo);
        this.folderTitleText = quickOptionTitleEditText;
    }

    private final void initTitleContainerLayout(int i6) {
        getLayoutParams().width = i6;
        getLayoutParams().height = this.layoutInfo.getTitleInfo$uicommon_release().getContainerHeight();
        setPaddingRelative(this.layoutInfo.getTitleInfo$uicommon_release().getContainerLeftPadding(), this.layoutInfo.getTitleInfo$uicommon_release().getContainerTopPadding(), this.layoutInfo.getTitleInfo$uicommon_release().getContainerRightPadding(), this.layoutInfo.getTitleInfo$uicommon_release().getContainerBottomPadding());
    }

    private final void initTitleTextView() {
        TextView textView = (TextView) findViewById(R.id.quickoption_title_text);
        k.l(textView, "textView");
        settingTextView(textView);
    }

    private final void settingTextView(TextView textView) {
        textView.getLayoutParams().width = (((getLayoutParams().width - this.layoutInfo.getTitleInfo$uicommon_release().getContainerLeftPadding()) - this.layoutInfo.getTitleInfo$uicommon_release().getContainerRightPadding()) - this.layoutInfo.getTitleInfo$uicommon_release().getGapBetweenTitleAndAppInfo()) - this.layoutInfo.getTitleInfo$uicommon_release().getAppInfoContainerWidth();
        textView.setTextSize(0, this.layoutInfo.getTitleInfo$uicommon_release().getTextSize());
        textView.setText(getTitle());
        if (k.d(getContext().getResources().getString(R.string.folder_name_hint), getTitle())) {
            textView.setTextColor(getContext().getResources().getColor(R.color.quick_option_popup_title_folder_hint_color, null));
        }
    }

    public final void closeKeyboard() {
        QuickOptionTitleEditText quickOptionTitleEditText = this.folderTitleText;
        if (quickOptionTitleEditText != null) {
            ((InputMethodManager) getContext().getSystemService(InputMethodManager.class)).hideSoftInputFromWindow(quickOptionTitleEditText.getWindowToken(), 0);
        }
    }

    public final boolean getDockedTaskbar() {
        return this.dockedTaskbar;
    }

    public final QuickOptionTitleEditText getFolderTitleText() {
        return this.folderTitleText;
    }

    public final void init(PopupAnchorInfo popupAnchorInfo, int i6, String str, boolean z2) {
        k.m(popupAnchorInfo, "itemInfo");
        this.itemInfo = popupAnchorInfo;
        this.itemLabel = str;
        initTitleContainerLayout(i6);
        if (popupAnchorInfo.isFolderItem()) {
            initFolderTitleView(z2);
        } else {
            initTitleTextView();
        }
    }

    public final void performRequest() {
        QuickOptionTitleEditText quickOptionTitleEditText = this.folderTitleText;
        if (quickOptionTitleEditText != null) {
            quickOptionTitleEditText.setEnabled(true);
            quickOptionTitleEditText.requestFocus();
            quickOptionTitleEditText.setSelection(quickOptionTitleEditText.getText().length());
        }
    }

    public final void setDockedTaskbar(boolean z2) {
        this.dockedTaskbar = z2;
    }

    public final void setFolderTitleText(QuickOptionTitleEditText quickOptionTitleEditText) {
        this.folderTitleText = quickOptionTitleEditText;
    }

    public final String titleInfo() {
        return getTitle();
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public QuickOptionTitle(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 4, null);
        k.m(context, "context");
    }

    public /* synthetic */ QuickOptionTitle(Context context, AttributeSet attributeSet, int i6, int i10, f fVar) {
        this(context, (i10 & 2) != 0 ? null : attributeSet, (i10 & 4) != 0 ? 0 : i6);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public QuickOptionTitle(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        k.m(context, "context");
        this.layoutInfo = QuickOptionLayoutInfo.Companion.getInstance(context);
    }
}
