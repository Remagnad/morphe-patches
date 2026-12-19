package com.google.api.services.youtube.model;

import com.google.api.client.json.GenericJson;
import com.google.api.client.util.Key;

/* JADX INFO: loaded from: classes.dex */
public final class LevelDetails extends GenericJson {

    @Key
    private String displayName;

    public String getDisplayName() {
        return this.displayName;
    }

    public LevelDetails setDisplayName(String str) {
        this.displayName = str;
        return this;
    }

    @Override // com.google.api.client.json.GenericJson, com.google.api.client.util.GenericData
    public LevelDetails set(String str, Object obj) {
        return (LevelDetails) super.set(str, obj);
    }

    @Override // com.google.api.client.json.GenericJson, com.google.api.client.util.GenericData, java.util.AbstractMap
    public LevelDetails clone() {
        return (LevelDetails) super.clone();
    }
}
