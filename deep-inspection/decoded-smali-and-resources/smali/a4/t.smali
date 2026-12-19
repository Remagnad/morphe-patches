.class public final synthetic La4/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La4/w;


# instance fields
.field public final synthetic a:La4/x;

.field public final synthetic b:Lf4/e;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lfe/g;


# direct methods
.method public synthetic constructor <init>(La4/x;Lf4/e;Ljava/lang/Object;Lfe/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La4/t;->a:La4/x;

    iput-object p2, p0, La4/t;->b:Lf4/e;

    iput-object p3, p0, La4/t;->c:Ljava/lang/Object;

    iput-object p4, p0, La4/t;->d:Lfe/g;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, La4/t;->c:Ljava/lang/Object;

    iget-object v1, p0, La4/t;->d:Lfe/g;

    iget-object v2, p0, La4/t;->a:La4/x;

    iget-object p0, p0, La4/t;->b:Lf4/e;

    invoke-virtual {v2, p0, v0, v1}, La4/x;->a(Lf4/e;Ljava/lang/Object;Lfe/g;)V

    return-void
.end method
