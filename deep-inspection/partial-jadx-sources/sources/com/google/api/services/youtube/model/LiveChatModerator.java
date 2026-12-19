package com.google.api.services.youtube.model;

import com.google.api.client.json.GenericJson;
import com.google.api.client.util.Key;

/* JADX INFO: loaded from: classes.dex */
public final class LiveChatModerator extends GenericJson {

    @Key
    private String etag;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    @Key
    private String f5578id;

    @Key
    private String kind;

    @Key
    private LiveChatModeratorSnippet snippet;

    public String getEtag() {
        return this.etag;
    }

    public String getId() {
        return this.f5578id;
    }

    public String getKind() {
        return this.kind;
    }

    public LiveChatModeratorSnippet getSnippet() {
        return this.snippet;
    }

    public LiveChatModerator setEtag(String str) {
        this.etag = str;
        return this;
    }

    public LiveChatModerator setId(String str) {
        this.f5578id = str;
        return this;
    }

    public LiveChatModerator setKind(String str) {
        this.kind = str;
        return this;
    }

    public LiveChatModerator setSnippet(LiveChatModeratorSnippet liveChatModeratorSnippet) {
        this.snippet = liveChatModeratorSnippet;
        return this;
    }

    @Override // com.google.api.client.json.GenericJson, com.google.api.client.util.GenericData
    public LiveChatModerator set(String str, Object obj) {
        return (LiveChatModerator) super.set(str, obj);
    }

    @Override // com.google.api.client.json.GenericJson, com.google.api.client.util.GenericData, java.util.AbstractMap
    public LiveChatModerator clone() {
        return (LiveChatModerator) super.clone();
    }
}
