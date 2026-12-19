package com.samsung.app.honeyspace.edge.backup;

import android.util.Log;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.Attributes;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.XMLReader;
import org.xml.sax.helpers.DefaultHandler;
import y0.w;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends DefaultHandler {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Boolean f7842e = Boolean.FALSE;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f7843h = "";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final w f7844i = new w();

    public g(File file) throws SAXException {
        SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
        sAXParserFactoryNewInstance.setNamespaceAware(true);
        XMLReader xMLReader = sAXParserFactoryNewInstance.newSAXParser().getXMLReader();
        xMLReader.setContentHandler(this);
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                xMLReader.parse(new InputSource(new InputStreamReader(fileInputStream, StandardCharsets.UTF_8)));
                fileInputStream.close();
            } catch (Throwable th2) {
                try {
                    fileInputStream.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (IOException e3) {
            Log.e("Edge.MultiWindowXmlParser", e3.toString());
        }
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public final void characters(char[] cArr, int i6, int i10) {
        if (this.f7842e.booleanValue()) {
            this.f7843h += new String(cArr, i6, i10);
        }
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public final void endElement(String str, String str2, String str3) {
        boolean zEqualsIgnoreCase = str2.equalsIgnoreCase("multi_window_tray");
        w wVar = this.f7844i;
        if (zEqualsIgnoreCase) {
            wVar.f25894a = Integer.parseInt(this.f7843h);
        } else if (str2.equalsIgnoreCase("appdock_handler_active_area")) {
            wVar.f25895b = Integer.parseInt(this.f7843h);
        }
        this.f7842e = Boolean.FALSE;
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public final void startElement(String str, String str2, String str3, Attributes attributes) {
        this.f7842e = Boolean.TRUE;
        this.f7843h = "";
    }
}
