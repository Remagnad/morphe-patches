package wk;

import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import com.samsung.android.gtscell.data.FieldName;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends Handler {
    public o(Looper looper) {
        super(looper);
    }

    public final void a(cl.d dVar, Configuration configuration) {
        int cocktailId = dVar.getCocktail().getCocktailId();
        Message messageObtainMessage = obtainMessage(cocktailId);
        messageObtainMessage.obj = dVar;
        Bundle bundle = new Bundle();
        bundle.putParcelable(FieldName.CONFIG, configuration);
        messageObtainMessage.setData(bundle);
        if (hasMessages(cocktailId)) {
            Log.i("Edge.ConfigChangedHandler", "onConfigurationChanged: remove message already in queue - " + cocktailId);
            removeMessages(cocktailId);
        }
        sendMessage(messageObtainMessage);
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        super.handleMessage(message);
        cl.d dVar = (cl.d) message.obj;
        dVar.y((Configuration) message.getData().getParcelable(FieldName.CONFIG));
        if (uh.a.f24093l && dVar.f4651n) {
            dVar.a();
        }
    }
}
