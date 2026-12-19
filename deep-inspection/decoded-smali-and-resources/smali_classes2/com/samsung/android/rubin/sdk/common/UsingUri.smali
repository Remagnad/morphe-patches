.class public interface abstract Lcom/samsung/android/rubin/sdk/common/UsingUri;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;->$$INSTANCE:Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/UsingUri;->Companion:Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;

    return-void
.end method


# virtual methods
.method public abstract getUris()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end method
