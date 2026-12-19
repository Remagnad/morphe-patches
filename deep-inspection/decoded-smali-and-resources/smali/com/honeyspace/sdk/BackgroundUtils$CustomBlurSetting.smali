.class public final enum Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/BackgroundUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CustomBlurSetting"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

.field public static final enum DefaultSetting:Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

.field public static final enum FolderSetting:Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;->DefaultSetting:Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;->FolderSetting:Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    const-string v1, "DefaultSetting"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;->DefaultSetting:Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    new-instance v0, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    const-string v1, "FolderSetting"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;->FolderSetting:Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    invoke-static {}, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;->$values()[Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;->$VALUES:[Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;->$VALUES:[Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    return-object v0
.end method
