package com.samsung.app.honeyspace.edge.backup;

import android.util.Log;
import android.util.Xml;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.log.SALogging;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import org.xmlpull.v1.XmlSerializer;

/* JADX INFO: loaded from: classes2.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f7841a;

    public f(int i6) {
        this.f7841a = new ArrayList(i6);
    }

    public final void a(Object obj) {
        if (obj == null) {
            return;
        }
        boolean z2 = obj instanceof Object[];
        ArrayList arrayList = this.f7841a;
        if (z2) {
            Object[] objArr = (Object[]) obj;
            if (objArr.length > 0) {
                arrayList.ensureCapacity(arrayList.size() + objArr.length);
                Collections.addAll(arrayList, objArr);
                return;
            }
            return;
        }
        if (obj instanceof Collection) {
            arrayList.addAll((Collection) obj);
            return;
        }
        if (obj instanceof Iterable) {
            Iterator it = ((Iterable) obj).iterator();
            while (it.hasNext()) {
                arrayList.add(it.next());
            }
        } else {
            if (!(obj instanceof Iterator)) {
                throw new UnsupportedOperationException("Don't know how to spread " + obj.getClass());
            }
            Iterator it2 = (Iterator) obj;
            while (it2.hasNext()) {
                arrayList.add(it2.next());
            }
        }
    }

    public final File b(String str) throws IOException {
        Log.i("Edge.GenerateXML", "strPath: " + str);
        File file = new File(str);
        if (!file.exists()) {
            Log.i("Edge.GenerateXML", file.mkdir() + "folder created last");
        }
        File file2 = new File(file.getPath() + "/cocktailbar.xml");
        if ((file2.exists() && !file2.delete()) || !file2.createNewFile()) {
            return null;
        }
        XmlSerializer xmlSerializerNewSerializer = Xml.newSerializer();
        OutputStreamWriter outputStreamWriter = new OutputStreamWriter(new FileOutputStream(file2), StandardCharsets.UTF_8);
        xmlSerializerNewSerializer.setOutput(outputStreamWriter);
        xmlSerializerNewSerializer.startDocument("UTF-8", Boolean.TRUE);
        xmlSerializerNewSerializer.startTag("", "Edge.cocktailbar");
        for (c cVar : this.f7841a) {
            if (cVar.f7829a == null || cVar.f7830b == null || cVar.f7831c == null) {
                Log.i("Edge.GenerateXML", "Wrong backup value " + cVar.f7829a + " " + cVar.f7830b + " " + cVar.f7831c);
            } else {
                xmlSerializerNewSerializer.startTag("", "setting");
                xmlSerializerNewSerializer.attribute("", FlagManager.EXTRA_NAME, cVar.f7829a);
                xmlSerializerNewSerializer.startTag("", "value");
                xmlSerializerNewSerializer.text(cVar.f7830b);
                xmlSerializerNewSerializer.endTag("", "value");
                xmlSerializerNewSerializer.startTag("", SALogging.Constants.Detail.KEY_TYPE);
                xmlSerializerNewSerializer.text(cVar.f7831c);
                xmlSerializerNewSerializer.endTag("", SALogging.Constants.Detail.KEY_TYPE);
                xmlSerializerNewSerializer.endTag("", "setting");
            }
        }
        xmlSerializerNewSerializer.endTag("", "Edge.cocktailbar");
        xmlSerializerNewSerializer.endDocument();
        try {
            outputStreamWriter.flush();
            outputStreamWriter.close();
        } catch (IOException e3) {
            Log.e("Edge.GenerateXML", e3.toString());
        }
        return file2;
    }

    public f(ArrayList arrayList) {
        this.f7841a = arrayList;
    }
}
