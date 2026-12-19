package wk;

import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import com.samsung.android.cocktailbar.Cocktail;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends Handler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference f25118a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f25119b;

    public q(Looper looper, i iVar) {
        super(looper);
        this.f25118a = new WeakReference(iVar);
    }

    public final void a(int i6, boolean z2, ArrayList arrayList) {
        this.f25119b = 0;
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            Cocktail cocktail = (Cocktail) it.next();
            int cocktailId = cocktail.getCocktailId();
            Message messageObtainMessage = obtainMessage(cocktailId);
            messageObtainMessage.obj = cocktail;
            int cocktailId2 = ((Cocktail) arrayList.get(i6)).getCocktailId();
            int size = arrayList.size();
            Bundle bundle = new Bundle();
            bundle.putBoolean("isSecurityStatus", z2);
            bundle.putInt("currCocktailId", cocktailId2);
            bundle.putInt("cocktailListSize", size);
            messageObtainMessage.setData(bundle);
            if (hasMessages(cocktailId)) {
                Log.i("Edge.CocktailBarPanelManager", "onDensityChanged: remove message already in queue - " + cocktailId);
                removeMessages(cocktailId);
            }
            sendMessage(messageObtainMessage);
        }
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        super.handleMessage(message);
        this.f25119b++;
        Cocktail cocktail = (Cocktail) message.obj;
        WeakReference weakReference = this.f25118a;
        ((i) weakReference.get()).B(cocktail);
        cl.d dVarD = ((i) weakReference.get()).d(cocktail.getCocktailId());
        if (dVarD == null) {
            return;
        }
        int i6 = message.getData().getInt("cocktailListSize", -1);
        int i10 = message.getData().getInt("currCocktailId", -1);
        if (this.f25119b == i6) {
            ((i) weakReference.get()).x(i10);
        }
        if (message.getData().getBoolean("isSecurityStatus", false)) {
            if (dVarD.j()) {
                dVarD.a();
            } else {
                dVarD.r();
            }
        }
    }
}
