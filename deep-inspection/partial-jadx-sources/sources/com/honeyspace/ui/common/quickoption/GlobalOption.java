package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.EditLockPopup;
import dn.n;
import gi.k;
import kotlinx.coroutines.CoroutineScope;
import mm.d;

/* JADX INFO: loaded from: classes2.dex */
public class GlobalOption implements View.OnClickListener {
    public um.a close;
    private final d commonDataSource$delegate;
    private final Context context;
    private final HoneyPot honeyPot;
    private final int iconResId;
    private final PopupAnchorInfo itemInfo;
    private final int labelResId;
    private final d saLogging$delegate;
    private String saLoggingDetail;

    public interface Factory {

        public static final class DefaultImpls {
            public static /* synthetic */ boolean isSupported$default(Factory factory, Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo, int i6, Object obj) {
                if (obj != null) {
                    throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: isSupported");
                }
                if ((i6 & 8) != 0) {
                    honeySpaceInfo = null;
                }
                return factory.isSupported(context, popupAnchorInfo, disableCandidateAppCache, honeySpaceInfo);
            }
        }

        GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope);

        boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo);
    }

    public GlobalOption(int i6, int i10, PopupAnchorInfo popupAnchorInfo, Context context, HoneyPot honeyPot) {
        k.m(popupAnchorInfo, "itemInfo");
        k.m(context, "context");
        k.m(honeyPot, "honeyPot");
        this.iconResId = i6;
        this.labelResId = i10;
        this.itemInfo = popupAnchorInfo;
        this.context = context;
        this.honeyPot = honeyPot;
        this.saLoggingDetail = "";
        this.commonDataSource$delegate = k.G(new GlobalOption$commonDataSource$2(this));
        this.saLogging$delegate = k.G(new GlobalOption$saLogging$2(this));
    }

    private final CommonSettingsDataSource getCommonDataSource() {
        return (CommonSettingsDataSource) this.commonDataSource$delegate.getValue();
    }

    private final SALogging getSaLogging() {
        return (SALogging) this.saLogging$delegate.getValue();
    }

    public final um.a getClose() {
        um.a aVar = this.close;
        if (aVar != null) {
            return aVar;
        }
        k.Z("close");
        throw null;
    }

    public final Context getContext() {
        return this.context;
    }

    public final HoneyPot getHoneyPot() {
        return this.honeyPot;
    }

    public final PopupAnchorInfo getItemInfo() {
        return this.itemInfo;
    }

    public int getLabelResId() {
        return this.labelResId;
    }

    public final String getSaLoggingDetail() {
        return this.saLoggingDetail;
    }

    public boolean isDisableOption(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "itemInfo");
        return false;
    }

    public final boolean isEditLockMode() {
        return getCommonDataSource().get(CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        SALogging saLogging = getSaLogging();
        Context context = this.context;
        QuickOptionLoggerHelper quickOptionLoggerHelper = QuickOptionLoggerHelper.INSTANCE;
        SALogging.insertEventLog$default(saLogging, context, quickOptionLoggerHelper.getScreenIdForQuickOptions(this.honeyPot), quickOptionLoggerHelper.getEventIdForGlobalOption(this.itemInfo), 0L, this.saLoggingDetail, null, 40, null);
    }

    public final void setClose(um.a aVar) {
        k.m(aVar, "<set-?>");
        this.close = aVar;
    }

    public final void setIconAndLabel(ImageView imageView, TextView textView) {
        k.m(imageView, "iconView");
        imageView.setImageResource(this.iconResId);
        imageView.setColorFilter(imageView.getResources().getColor(R.color.quick_option_global_option_fg_color));
        if (textView != null) {
            String string = textView.getResources().getString(this.labelResId);
            k.l(string, "labelView.resources.getString(labelResId)");
            textView.setText(n.y0(string, "-\n", ""));
        }
    }

    public final void setSaLoggingDetail(String str) {
        k.m(str, "<set-?>");
        this.saLoggingDetail = str;
    }

    public final void showEditLockPopup() {
        EditLockPopup editLockPopup = EditLockPopup.INSTANCE;
        Context context = this.honeyPot.getView().getContext();
        k.l(context, "honeyPot.getView().context");
        View rootView = this.honeyPot.getView().getRootView();
        k.l(rootView, "honeyPot.getView().rootView");
        EditLockPopup.createAndShow$default(editLockPopup, context, rootView, false, null, 12, null);
    }

    public void showToastMessage(Context context, int i6, String str) {
        k.m(context, "context");
        Toast.makeText(context, context.getString(i6, str), 0).show();
    }
}
