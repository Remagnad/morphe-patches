package com.google.api.services.youtube.model;

import com.google.api.client.json.GenericJson;
import com.google.api.client.util.Key;

/* JADX INFO: loaded from: classes.dex */
public final class MembershipsLevel extends GenericJson {

    @Key
    private String etag;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    @Key
    private String f5582id;

    @Key
    private String kind;

    @Key
    private MembershipsLevelSnippet snippet;

    public String getEtag() {
        return this.etag;
    }

    public String getId() {
        return this.f5582id;
    }

    public String getKind() {
        return this.kind;
    }

    public MembershipsLevelSnippet getSnippet() {
        return this.snippet;
    }

    public MembershipsLevel setEtag(String str) {
        this.etag = str;
        return this;
    }

    public MembershipsLevel setId(String str) {
        this.f5582id = str;
        return this;
    }

    public MembershipsLevel setKind(String str) {
        this.kind = str;
        return this;
    }

    public MembershipsLevel setSnippet(MembershipsLevelSnippet membershipsLevelSnippet) {
        this.snippet = membershipsLevelSnippet;
        return this;
    }

    @Override // com.google.api.client.json.GenericJson, com.google.api.client.util.GenericData
    public MembershipsLevel set(String str, Object obj) {
        return (MembershipsLevel) super.set(str, obj);
    }

    @Override // com.google.api.client.json.GenericJson, com.google.api.client.util.GenericData, java.util.AbstractMap
    public MembershipsLevel clone() {
        return (MembershipsLevel) super.clone();
    }
}
