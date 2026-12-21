.class public Lcom/freebuff/screenagent/Selection;
.super Ljava/lang/Object;
.source "Selection.java"


# instance fields
.field public app:Ljava/lang/String;

.field public bounds:Landroid/graphics/Rect;

.field public description:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field public imageDataUrl:Ljava/lang/String;

.field public kind:Ljava/lang/String;

.field public selector:Ljava/lang/String;

.field public text:Ljava/lang/String;

.field public thumbnail:Landroid/graphics/Bitmap;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toJson()Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 23
    const-string v1, "id"

    iget-object v2, p0, Lcom/freebuff/screenagent/Selection;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 24
    const-string v1, "kind"

    iget-object v2, p0, Lcom/freebuff/screenagent/Selection;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 25
    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->title:Ljava/lang/String;

    const/16 v2, 0x78

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 26
    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->description:Ljava/lang/String;

    const/16 v2, 0x1f4

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->description:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->description:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "description"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 27
    :cond_0
    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->selector:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->selector:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->selector:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "selector"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 28
    :cond_1
    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->text:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->text:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "text"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 29
    :cond_2
    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->bounds:Landroid/graphics/Rect;

    if-eqz v1, :cond_3

    .line 30
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 31
    iget-object v2, p0, Lcom/freebuff/screenagent/Selection;->bounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-string v4, "x"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 32
    iget-object v2, p0, Lcom/freebuff/screenagent/Selection;->bounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-string v4, "y"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 33
    iget-object v2, p0, Lcom/freebuff/screenagent/Selection;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-string v4, "width"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 34
    iget-object v2, p0, Lcom/freebuff/screenagent/Selection;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-string v3, "height"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 35
    const-string v2, "bounds"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 37
    :cond_3
    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->imageDataUrl:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/freebuff/screenagent/Selection;->imageDataUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "image"

    iget-object v2, p0, Lcom/freebuff/screenagent/Selection;->imageDataUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 38
    :cond_4
    return-object v0
.end method
