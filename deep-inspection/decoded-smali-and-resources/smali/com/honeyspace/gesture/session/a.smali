.class public final synthetic Lcom/honeyspace/gesture/session/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic a:Lum/c;


# direct methods
.method public synthetic constructor <init>(Lum/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/session/a;->a:Lum/c;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/a;->a:Lum/c;

    invoke-static {p1, p0}, Lcom/honeyspace/gesture/session/InputSession$2$1;->a(Ljava/lang/Object;Lum/c;)Z

    move-result p0

    return p0
.end method
