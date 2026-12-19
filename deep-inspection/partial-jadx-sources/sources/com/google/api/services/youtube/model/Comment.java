package com.google.api.services.youtube.model;

import com.google.api.client.json.GenericJson;
import com.google.api.client.util.Key;

/* JADX INFO: loaded from: classes.dex */
public final class Comment extends GenericJson {

    @Key
    private String etag;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    @Key
    private String f5568id;

    @Key
    private String kind;

    @Key
    private CommentSnippet snippet;

    public String getEtag() {
        return this.etag;
    }

    public String getId() {
        return this.f5568id;
    }

    public String getKind() {
        return this.kind;
    }

    public CommentSnippet getSnippet() {
        return this.snippet;
    }

    public Comment setEtag(String str) {
        this.etag = str;
        return this;
    }

    public Comment setId(String str) {
        this.f5568id = str;
        return this;
    }

    public Comment setKind(String str) {
        this.kind = str;
        return this;
    }

    public Comment setSnippet(CommentSnippet commentSnippet) {
        this.snippet = commentSnippet;
        return this;
    }

    @Override // com.google.api.client.json.GenericJson, com.google.api.client.util.GenericData
    public Comment set(String str, Object obj) {
        return (Comment) super.set(str, obj);
    }

    @Override // com.google.api.client.json.GenericJson, com.google.api.client.util.GenericData, java.util.AbstractMap
    public Comment clone() {
        return (Comment) super.clone();
    }
}
