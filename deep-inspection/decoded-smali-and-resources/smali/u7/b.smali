.class public final Lu7/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final d:Lu7/b;

.field public static final e:Lu7/b;

.field public static final f:Lu7/b;

.field public static final g:Lu7/b;

.field public static final h:Lu7/b;

.field public static final i:Lu7/b;

.field public static final j:Lu7/b;

.field public static final k:Lu7/b;

.field public static final l:Ljava/util/HashMap;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lw7/c;

.field public final c:Lv7/f;


# direct methods
.method public static constructor <clinit>()V
    .locals 11

    new-instance v0, Lu7/b;

    sget-object v1, Lw7/c;->m:Lw7/c;

    invoke-direct {v0, v1}, Lu7/b;-><init>(Lw7/c;)V

    sput-object v0, Lu7/b;->d:Lu7/b;

    new-instance v1, Lu7/b;

    sget-object v2, Lw7/c;->n:Lw7/c;

    invoke-direct {v1, v2}, Lu7/b;-><init>(Lw7/c;)V

    sput-object v1, Lu7/b;->e:Lu7/b;

    new-instance v2, Lu7/b;

    sget-object v3, Lw7/c;->o:Lw7/c;

    invoke-direct {v2, v3}, Lu7/b;-><init>(Lw7/c;)V

    sput-object v2, Lu7/b;->f:Lu7/b;

    new-instance v3, Lu7/b;

    sget-object v4, Lw7/c;->p:Lw7/c;

    invoke-direct {v3, v4}, Lu7/b;-><init>(Lw7/c;)V

    sput-object v3, Lu7/b;->g:Lu7/b;

    new-instance v4, Lu7/b;

    sget-object v5, Lw7/c;->q:Lw7/c;

    invoke-direct {v4, v5}, Lu7/b;-><init>(Lw7/c;)V

    sput-object v4, Lu7/b;->h:Lu7/b;

    new-instance v5, Lu7/b;

    sget-object v6, Lw7/c;->r:Lw7/c;

    invoke-direct {v5, v6}, Lu7/b;-><init>(Lw7/c;)V

    sput-object v5, Lu7/b;->i:Lu7/b;

    new-instance v6, Lu7/b;

    sget-object v7, Lw7/c;->s:Lw7/c;

    invoke-direct {v6, v7}, Lu7/b;-><init>(Lw7/c;)V

    sput-object v6, Lu7/b;->j:Lu7/b;

    new-instance v7, Lu7/b;

    sget-object v8, Lw7/c;->t:Lw7/c;

    invoke-direct {v7, v8}, Lu7/b;-><init>(Lw7/c;)V

    sput-object v7, Lu7/b;->k:Lu7/b;

    new-instance v8, Lu7/b;

    sget-object v9, Lw7/c;->u:Lw7/c;

    invoke-direct {v8, v9}, Lu7/b;-><init>(Lw7/c;)V

    new-instance v9, Lu7/b;

    sget-object v10, Lw7/c;->x:Lw7/c;

    invoke-direct {v9, v10}, Lu7/b;-><init>(Lw7/c;)V

    new-instance v9, Lu7/b;

    sget-object v10, Lw7/c;->y:Lw7/c;

    invoke-direct {v9, v10}, Lu7/b;-><init>(Lw7/c;)V

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    sput-object v9, Lu7/b;->l:Ljava/util/HashMap;

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v10, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v0, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-virtual {v9, v0, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lw7/c;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 2
    iput-object p1, p0, Lu7/b;->a:Ljava/lang/String;

    .line 3
    iput-object p2, p0, Lu7/b;->b:Lw7/c;

    .line 4
    invoke-static {p2}, Lv7/f;->d(Lw7/c;)Lv7/f;

    move-result-object p1

    iput-object p1, p0, Lu7/b;->c:Lv7/f;

    return-void

    :cond_0
    const/4 p0, 0x0

    .line 5
    throw p0
.end method

.method public constructor <init>(Lw7/c;)V
    .locals 1

    .line 6
    iget-object v0, p1, Lw7/c;->e:Ljava/lang/String;

    .line 7
    invoke-direct {p0, v0, p1}, Lu7/b;-><init>(Ljava/lang/String;Lw7/c;)V

    return-void
.end method

.method public static a(Ljava/lang/Class;)Lu7/b;
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lu7/b;->l:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lu7/b;

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    const/16 v2, 0x2f

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "L"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    new-instance p0, Lu7/b;

    :try_start_0
    const-string v1, "V"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lw7/c;->u:Lw7/c;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_2
    invoke-static {v0}, Lw7/c;->c(Ljava/lang/String;)Lw7/c;

    move-result-object v1

    :goto_1
    invoke-direct {p0, v0, v1}, Lu7/b;-><init>(Ljava/lang/String;Lw7/c;)V

    return-object p0

    :catch_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "descriptor == null"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final varargs b(Lu7/b;Ljava/lang/String;[Lu7/b;)Lu7/a;
    .locals 2

    new-instance v0, Lu7/a;

    new-instance v1, Lu7/c;

    invoke-direct {v1, p3}, Lu7/c;-><init>([Lu7/b;)V

    invoke-direct {v0, p0, p1, p2, v1}, Lu7/a;-><init>(Lu7/b;Lu7/b;Ljava/lang/String;Lu7/c;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lu7/b;

    if-eqz v0, :cond_0

    check-cast p1, Lu7/b;

    iget-object p1, p1, Lu7/b;->a:Ljava/lang/String;

    iget-object p0, p0, Lu7/b;->a:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Lu7/b;->a:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lu7/b;->a:Ljava/lang/String;

    return-object p0
.end method
