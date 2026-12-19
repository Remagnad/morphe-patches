.class public final Lfm/l;
.super Lorg/json/JSONObject;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 2
    iput p1, p0, Lfm/l;->a:I

    const/4 v0, 0x6

    if-ne p1, v0, :cond_0

    const-string p1, "Poor network connectivity. Please try again later. Please make sure app has internet access permission"

    goto :goto_0

    :cond_0
    const/4 v0, 0x5

    if-ne p1, v0, :cond_1

    const-string p1, "Please add \'android.permission.INTERNET\' in your applications manifest file."

    goto :goto_0

    :cond_1
    const/4 v0, 0x7

    if-ne p1, v0, :cond_2

    const-string p1, "Unable to process your request now. An internal error happened. Please try later."

    goto :goto_0

    :cond_2
    const/16 v0, 0x8

    if-ne p1, v0, :cond_3

    const-string p1, "Request to Branch server timed out. Please check your connection or try again later."

    goto :goto_0

    :cond_3
    const/16 v0, 0x9

    if-ne p1, v0, :cond_4

    const-string p1, "Request was canceled due to new requests being scheduled before it could be completed."

    goto :goto_0

    :cond_4
    const/16 v0, 0xa

    if-ne p1, v0, :cond_5

    const-string p1, "The search service is disabled."

    goto :goto_0

    :cond_5
    const/16 v0, 0xb

    if-ne p1, v0, :cond_6

    const-string p1, "Unable to open the destination application or its fallback url."

    goto :goto_0

    :cond_6
    const/16 v0, 0xc

    if-ne p1, v0, :cond_7

    const-string p1, "Unable to open the web url associated with the app."

    goto :goto_0

    :cond_7
    const/16 v0, 0xd

    if-ne p1, v0, :cond_8

    const-string p1, "Unable to open the Google Play Store for the app."

    goto :goto_0

    :cond_8
    const/16 v0, 0xe

    if-ne p1, v0, :cond_9

    const-string p1, "An unknown error happened. Unable to open the app."

    goto :goto_0

    :cond_9
    const-string p1, "An unknown error occurred."

    .line 3
    :goto_0
    iput-object p1, p0, Lfm/l;->b:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 1

    .line 4
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "message"

    .line 5
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lfm/l;->b:Ljava/lang/String;

    const-string p1, "code"

    .line 6
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/16 v0, 0x190

    if-ne p1, v0, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/16 v0, 0x191

    if-ne p1, v0, :cond_1

    const/4 p1, 0x3

    goto :goto_0

    :cond_1
    const/16 v0, 0x194

    if-ne p1, v0, :cond_2

    const/4 p1, 0x4

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    :goto_0
    iput p1, p0, Lfm/l;->a:I

    return-void
.end method
