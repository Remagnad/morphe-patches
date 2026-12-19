.class public interface abstract Lcom/honeyspace/sdk/source/OpenThemeDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;

.field public static final INVALID_COLOR:I = 0x1ffffff

.field public static final INVALID_INT_VALUE:I = -0x1

.field public static final INVALID_RESOURCE_ID:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;

    sput-object v0, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->Companion:Lcom/honeyspace/sdk/source/OpenThemeDataSource$Companion;

    return-void
.end method


# virtual methods
.method public abstract getIconPackage()Ljava/lang/String;
.end method

.method public abstract getThemeUpdateEvent()Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lum/a;",
            ">;"
        }
    .end annotation
.end method

.method public abstract isDefaultIconTheme()Z
.end method

.method public abstract isDefaultTheme()Z
.end method

.method public abstract isFromThemeResources(Lcom/honeyspace/sdk/source/entity/ThemeItem;Ljava/lang/String;)Z
.end method

.method public abstract loadBoolean(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Ljava/lang/Boolean;
.end method

.method public abstract loadColor(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I
.end method

.method public abstract loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;
.end method

.method public abstract loadInteger(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I
.end method
