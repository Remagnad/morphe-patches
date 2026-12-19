.class public interface abstract Lcom/honeyspace/ui/common/widget/BitmapRenderer;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;->$$INSTANCE:Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;

    sput-object v0, Lcom/honeyspace/ui/common/widget/BitmapRenderer;->Companion:Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;

    return-void
.end method


# virtual methods
.method public abstract draw(Landroid/graphics/Canvas;)V
.end method
