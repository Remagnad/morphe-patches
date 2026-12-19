package xn;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.Socket;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public abstract class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Logger f25786a = Logger.getLogger(m.class.getName());

    public static a a(Socket socket) throws IOException {
        if (socket == null) {
            throw new IllegalArgumentException("socket == null");
        }
        if (socket.getOutputStream() == null) {
            throw new IOException("socket's output stream == null");
        }
        nn.v vVar = new nn.v(2, socket);
        OutputStream outputStream = socket.getOutputStream();
        if (outputStream != null) {
            return new a(vVar, new a(outputStream, vVar));
        }
        throw new IllegalArgumentException("out == null");
    }

    public static b b(Socket socket) throws IOException {
        if (socket == null) {
            throw new IllegalArgumentException("socket == null");
        }
        if (socket.getInputStream() == null) {
            throw new IOException("socket's input stream == null");
        }
        nn.v vVar = new nn.v(2, socket);
        InputStream inputStream = socket.getInputStream();
        if (inputStream != null) {
            return new b(vVar, new b(inputStream, vVar));
        }
        throw new IllegalArgumentException("in == null");
    }
}
