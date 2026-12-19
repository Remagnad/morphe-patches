package com.google.api.client.util.store;

import com.google.api.client.util.IOUtils;
import com.google.api.client.util.Maps;
import i4.e;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.Serializable;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.attribute.AclEntry;
import java.nio.file.attribute.AclEntryPermission;
import java.nio.file.attribute.AclEntryType;
import java.nio.file.attribute.AclFileAttributeView;
import java.nio.file.attribute.PosixFilePermission;
import java.nio.file.attribute.UserPrincipal;
import java.util.HashMap;
import java.util.HashSet;
import java.util.logging.Logger;
import q7.d0;
import q7.m;
import q7.o;
import q7.q;

/* JADX INFO: loaded from: classes.dex */
public class FileDataStoreFactory extends AbstractDataStoreFactory {
    private final File dataDirectory;
    private static final Logger LOGGER = Logger.getLogger(FileDataStoreFactory.class.getName());
    private static final boolean IS_WINDOWS = System.getProperty(e.c(20)).startsWith("WINDOWS");

    public static class FileDataStore<V extends Serializable> extends AbstractMemoryDataStore<V> {
        private final File dataFile;

        public FileDataStore(FileDataStoreFactory fileDataStoreFactory, File file, String str) throws IOException {
            super(fileDataStoreFactory, str);
            File file2 = new File(file, str);
            this.dataFile = file2;
            if (IOUtils.isSymbolicLink(file2)) {
                throw new IOException("unable to use a symbolic link: " + file2);
            }
            if (!file2.createNewFile()) {
                this.keyValueMap = (HashMap) IOUtils.deserialize(new FileInputStream(file2));
            } else {
                this.keyValueMap = Maps.newHashMap();
                save();
            }
        }

        @Override // com.google.api.client.util.store.AbstractMemoryDataStore
        public void save() throws IOException {
            IOUtils.serialize(this.keyValueMap, new FileOutputStream(this.dataFile));
        }

        @Override // com.google.api.client.util.store.AbstractDataStore, com.google.api.client.util.store.DataStore
        public FileDataStoreFactory getDataStoreFactory() {
            return (FileDataStoreFactory) super.getDataStoreFactory();
        }
    }

    public FileDataStoreFactory(File file) throws IOException {
        File canonicalFile = file.getCanonicalFile();
        this.dataDirectory = canonicalFile;
        if (IOUtils.isSymbolicLink(canonicalFile)) {
            throw new IOException("unable to use a symbolic link: " + canonicalFile);
        }
        if (!canonicalFile.exists() && !canonicalFile.mkdirs()) {
            throw new IOException("unable to create directory: " + canonicalFile);
        }
        if (IS_WINDOWS) {
            setPermissionsToOwnerOnlyWindows(canonicalFile);
        } else {
            setPermissionsToOwnerOnly(canonicalFile);
        }
    }

    public static void setPermissionsToOwnerOnly(File file) {
        HashSet hashSet = new HashSet();
        hashSet.add(PosixFilePermission.OWNER_READ);
        hashSet.add(PosixFilePermission.OWNER_WRITE);
        hashSet.add(PosixFilePermission.OWNER_EXECUTE);
        try {
            Files.setPosixFilePermissions(Paths.get(file.getAbsolutePath(), new String[0]), hashSet);
        } catch (IllegalArgumentException | SecurityException unused) {
        } catch (UnsupportedOperationException unused2) {
            LOGGER.warning("Unable to set permissions for " + file + ", because you are running on a non-POSIX file system.");
        }
    }

    public static void setPermissionsToOwnerOnlyWindows(File file) throws IOException {
        Path path = Paths.get(file.getAbsolutePath(), new String[0]);
        UserPrincipal userPrincipalLookupPrincipalByName = path.getFileSystem().getUserPrincipalLookupService().lookupPrincipalByName("OWNER@");
        AclFileAttributeView aclFileAttributeView = (AclFileAttributeView) Files.getFileAttributeView(path, AclFileAttributeView.class, new LinkOption[0]);
        AclEntryPermission aclEntryPermission = AclEntryPermission.APPEND_DATA;
        AclEntryPermission aclEntryPermission2 = AclEntryPermission.DELETE;
        AclEntryPermission aclEntryPermission3 = AclEntryPermission.DELETE_CHILD;
        AclEntryPermission aclEntryPermission4 = AclEntryPermission.READ_ACL;
        AclEntryPermission aclEntryPermission5 = AclEntryPermission.READ_ATTRIBUTES;
        AclEntryPermission aclEntryPermission6 = AclEntryPermission.READ_DATA;
        AclEntryPermission[] aclEntryPermissionArr = {AclEntryPermission.READ_NAMED_ATTRS, AclEntryPermission.SYNCHRONIZE, AclEntryPermission.WRITE_ACL, AclEntryPermission.WRITE_ATTRIBUTES, AclEntryPermission.WRITE_DATA, AclEntryPermission.WRITE_NAMED_ATTRS, AclEntryPermission.WRITE_OWNER};
        int i6 = q.f20766i;
        Object[] objArr = new Object[13];
        objArr[0] = aclEntryPermission;
        objArr[1] = aclEntryPermission2;
        objArr[2] = aclEntryPermission3;
        objArr[3] = aclEntryPermission4;
        objArr[4] = aclEntryPermission5;
        objArr[5] = aclEntryPermission6;
        System.arraycopy(aclEntryPermissionArr, 0, objArr, 6, 7);
        AclEntry aclEntryBuild = AclEntry.newBuilder().setType(AclEntryType.ALLOW).setPrincipal(userPrincipalLookupPrincipalByName).setPermissions(q.x(13, objArr)).build();
        m mVar = o.f20761h;
        Object[] objArr2 = {aclEntryBuild};
        if (aclEntryBuild == null) {
            throw new NullPointerException("at index 0");
        }
        aclFileAttributeView.setAcl(new d0(1, objArr2));
    }

    @Override // com.google.api.client.util.store.AbstractDataStoreFactory
    public <V extends Serializable> DataStore<V> createDataStore(String str) {
        return new FileDataStore(this, this.dataDirectory, str);
    }

    public final File getDataDirectory() {
        return this.dataDirectory;
    }
}
