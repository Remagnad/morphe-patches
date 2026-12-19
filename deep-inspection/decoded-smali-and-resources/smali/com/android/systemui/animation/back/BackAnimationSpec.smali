.class public interface abstract Lcom/android/systemui/animation/back/BackAnimationSpec;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/animation/back/BackAnimationSpec$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/android/systemui/animation/back/BackAnimationSpec$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/android/systemui/animation/back/BackAnimationSpec$Companion;->$$INSTANCE:Lcom/android/systemui/animation/back/BackAnimationSpec$Companion;

    sput-object v0, Lcom/android/systemui/animation/back/BackAnimationSpec;->Companion:Lcom/android/systemui/animation/back/BackAnimationSpec$Companion;

    return-void
.end method


# virtual methods
.method public abstract getBackTransformation(Landroid/window/BackEvent;FLcom/android/systemui/animation/back/BackTransformation;)V
.end method
