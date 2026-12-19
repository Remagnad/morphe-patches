package com.samsung.app.honeyspace.edge.controller;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import com.samsung.android.cocktailbar.Cocktail;
import java.lang.ref.WeakReference;
import wk.i;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailUpdateHandler extends Handler {
    private static final int SHOW_COCKTAIL_EXPANDABLE_TRAY_DELAY_MS = 10;
    private static final String TAG = "Edge.CocktailUpdateHandler";
    private final WeakReference<CocktailBarUiController> mController;
    private final i mPanelManager;

    public CocktailUpdateHandler(Looper looper, CocktailBarUiController cocktailBarUiController, i iVar) {
        super(looper);
        this.mController = new WeakReference<>(cocktailBarUiController);
        this.mPanelManager = iVar;
    }

    private void showPanel(CocktailBarUiController cocktailBarUiController, Message message) {
        if (message.arg1 == 0 || cocktailBarUiController.isExpandableTray()) {
            Object obj = message.obj;
            if (!(obj instanceof Integer)) {
                Log.e(TAG, "CocktailUpdateHandler - invalid show panel message");
                return;
            }
            int iIntValue = ((Integer) obj).intValue();
            i iVar = this.mPanelManager;
            if (iVar != null) {
                iVar.x(iIntValue);
            }
            if (message.arg1 == 1) {
                cocktailBarUiController.expandTray();
            }
        }
    }

    private void updateCocktail(CocktailBarUiController cocktailBarUiController, Message message) {
        Object obj = message.obj;
        if (obj instanceof Cocktail) {
            cocktailBarUiController.handleUpdateCocktail((Cocktail) obj);
        } else {
            Log.e(TAG, "CocktailUpdateHandler - invalid message");
        }
    }

    @Override // android.os.Handler
    public void dispatchMessage(Message message) {
        CocktailBarUiController cocktailBarUiController = this.mController.get();
        if (cocktailBarUiController == null) {
            return;
        }
        if (!cocktailBarUiController.isMainWindowCreated()) {
            Log.i(TAG, "CocktailUpdateHandler: Window not created yet");
            return;
        }
        if (message.what == Integer.MIN_VALUE) {
            showPanel(cocktailBarUiController, message);
        } else {
            updateCocktail(cocktailBarUiController, message);
        }
        super.dispatchMessage(message);
    }

    public void sendShowCocktail(int i6, boolean z2, int i10) {
        Log.i(TAG, "onShowCocktail: " + i6);
        Message messageObtainMessage = obtainMessage(Integer.MIN_VALUE);
        messageObtainMessage.obj = Integer.valueOf(i6);
        messageObtainMessage.arg1 = i10;
        if (hasMessages(Integer.MIN_VALUE)) {
            Log.i(TAG, "onShowCocktail: remove message already in queue" + i6);
            removeMessages(Integer.MIN_VALUE);
        }
        sendMessageDelayed(messageObtainMessage, z2 ? 10L : 300L);
    }

    public void sendUpdateCocktail(Cocktail cocktail, int i6) {
        Message messageObtainMessage = obtainMessage(i6);
        messageObtainMessage.obj = cocktail;
        if (cocktail.getCocktailInfo().getContentView() != null && hasMessages(i6)) {
            Log.i(TAG, "onUpdateCocktail: remove message already in queue - " + i6);
            removeMessages(i6);
        }
        sendMessage(messageObtainMessage);
    }
}
