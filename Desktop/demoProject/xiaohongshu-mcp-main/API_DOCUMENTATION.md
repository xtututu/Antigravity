# 小红书 MCP 服务 API 文档

## 概述

小红书 MCP 服务提供了一套 RESTful API 接口，用于访问和操作小红书平台的功能。这些 API 接口位于 `/api/v1/` 路径下，可以直接通过 HTTP 请求调用。

## 基础信息

- **API 基础 URL**: `http://localhost:18060/api/v1/`
- **认证方式**: 基于 Cookie 会话管理（服务会自动处理登录状态）
- **响应格式**: JSON

## 响应格式

### 成功响应
```json
{
  "success": true,
  "data": { ... },
  "message": "操作成功的描述信息"
}
```

### 错误响应
```json
{
  "error": "错误信息",
  "code": "错误代码",
  "details": "详细错误信息"
}
```

## API 端点列表

### 1. 检查登录状态

**GET /api/v1/login/status**

检查当前服务的登录状态。

#### 响应示例
```json
{
  "success": true,
  "data": {
    "is_logged_in": true,
    "username": "xiaohongshu-mcp"
  },
  "message": "检查登录状态成功"
}
```

### 2. 获取登录二维码

**GET /api/v1/login/qrcode**

获取登录二维码，用于扫码登录。

#### 响应示例
```json
{
  "success": true,
  "data": {
    "timeout": "600",
    "is_logged_in": false,
    "img": "base64_encoded_qrcode_image"
  },
  "message": "获取登录二维码成功"
}
```

### 3. 删除 Cookies

**POST /api/v1/login/logout**

删除当前的登录状态。

#### 响应示例
```json
{
  "success": true,
  "data": {
    "cookie_path": "/path/to/cookies/file",
    "message": "Cookies 已成功删除，登录状态已重置。下次操作时需要重新登录。"
  },
  "message": "删除 cookies 成功"
}
```

### 4. 发布内容

**POST /api/v1/publish**

发布图文内容。

#### 请求参数
```json
{
  "title": "内容标题",
  "content": "内容正文",
  "images": ["/path/to/image1.jpg", "/path/to/image2.jpg"],
  "tags": ["标签1", "标签2"]
}
```

#### 响应示例
```json
{
  "success": true,
  "data": {
    "title": "内容标题",
    "content": "内容正文",
    "images": 2,
    "status": "success",
    "post_id": "post123456"
  },
  "message": "发布成功"
}
```

### 5. 发布视频

**POST /api/v1/publish/video**

发布视频内容。

#### 请求参数
```json
{
  "title": "视频标题",
  "content": "视频描述",
  "video": "/path/to/video.mp4",
  "tags": ["标签1", "标签2"]
}
```

#### 响应示例
```json
{
  "success": true,
  "data": {
    "title": "视频标题",
    "content": "视频描述",
    "video": "/path/to/video.mp4",
    "status": "success",
    "post_id": "post123456"
  },
  "message": "视频发布成功"
}
```

### 6. 获取 Feeds 列表

**GET /api/v1/feeds**

获取推荐的 Feeds 列表。

#### 响应示例
```json
{
  "success": true,
  "data": {
    "feeds": [
      // Feed 列表数据
    ],
    "count": 20
  },
  "message": "获取Feeds列表成功"
}
```

### 7. 搜索 Feeds

**POST /api/v1/feeds/search** 或 **GET /api/v1/feeds/search?keyword=关键词**

根据关键词搜索 Feeds。

#### 请求参数
```json
{
  "keyword": "美食",
  "filters": {
    // 过滤条件（可选）
  }
}
```

#### 响应示例
```json
{
  "success": true,
  "data": {
    "feeds": [
      // 搜索结果 Feed 列表
    ],
    "count": 22
  },
  "message": "搜索Feeds成功"
}
```

### 8. 获取 Feed 详情

**POST /api/v1/feed/detail**

获取指定 Feed 的详细信息。

#### 请求参数
```json
{
  "feed_id": "feed123456",
  "xsec_token": "xsec_token_value",
  "load_all_comments": true,
  "comment_config": {
    "click_more_replies": true,
    "max_replies_threshold": 100,
    "max_comment_items": 50,
    "scroll_speed": "normal"
  }
}
```

#### 响应示例
```json
{
  "success": true,
  "data": {
    "feed_id": "feed123456",
    "data": {
      // Feed 详细信息
    }
  },
  "message": "获取Feed详情成功"
}
```

### 9. 获取用户主页

**POST /api/v1/user/profile**

获取指定用户的主页信息。

#### 请求参数
```json
{
  "user_id": "user123456",
  "xsec_token": "xsec_token_value"
}
```

#### 响应示例
```json
{
  "success": true,
  "data": {
    "data": {
      "userBasicInfo": {
        // 用户基本信息
      },
      "interactions": [
        // 用户互动信息
      ],
      "feeds": [
        // 用户发布的内容
      ]
    }
  },
  "message": "获取用户主页成功"
}
```

### 10. 获取我的信息

**GET /api/v1/user/me**

获取当前登录用户的信息。

#### 响应示例
```json
{
  "success": true,
  "data": {
    "data": {
      "userBasicInfo": {
        // 当前用户基本信息
      },
      "interactions": [
        // 当前用户互动信息
      ],
      "feeds": [
        // 当前用户发布的内容
      ]
    }
  },
  "message": "获取我的主页成功"
}
```

### 11. 发表评论

**POST /api/v1/comment/post**

发表评论到指定 Feed。

#### 请求参数
```json
{
  "feed_id": "feed123456",
  "xsec_token": "xsec_token_value",
  "content": "评论内容"
}
```

#### 响应示例
```json
{
  "success": true,
  "data": {
    "feed_id": "feed123456",
    "success": true,
    "message": "评论成功"
  },
  "message": "发表评论成功"
}
```

### 12. 回复评论

**POST /api/v1/comment/reply**

回复指定评论。

#### 请求参数
```json
{
  "feed_id": "feed123456",
  "xsec_token": "xsec_token_value",
  "comment_id": "comment123456",
  "user_id": "user123456",
  "content": "回复内容"
}
```

#### 响应示例
```json
{
  "success": true,
  "data": {
    "feed_id": "feed123456",
    "target_comment_id": "comment123456",
    "target_user_id": "user123456",
    "success": true,
    "message": "回复成功"
  },
  "message": "回复评论成功"
}
```

### 13. 点赞/取消点赞

**POST /api/v1/feed/like**

点赞或取消点赞指定 Feed。

#### 请求参数
```json
{
  "feed_id": "feed123456",
  "xsec_token": "xsec_token_value",
  "like": true
}
```

#### 响应示例
```json
{
  "success": true,
  "data": {
    "feed_id": "feed123456",
    "success": true,
    "message": "点赞成功"
  },
  "message": "点赞Feed成功"
}
```

### 14. 收藏/取消收藏

**POST /api/v1/feed/favorite**

收藏或取消收藏指定 Feed。

#### 请求参数
```json
{
  "feed_id": "feed123456",
  "xsec_token": "xsec_token_value",
  "favorite": true
}
```

#### 响应示例
```json
{
  "success": true,
  "data": {
    "feed_id": "feed123456",
    "success": true,
    "message": "收藏成功"
  },
  "message": "收藏Feed成功"
}
```

## 使用示例

### 使用 curl 调用 API

#### 检查登录状态
```bash
curl http://localhost:18060/api/v1/login/status
```

#### 搜索 Feeds
```bash
curl -X POST http://localhost:18060/api/v1/feeds/search \
  -H "Content-Type: application/json" \
  -d '{"keyword":"美食"}'
```

### 使用 JavaScript 调用 API

```javascript
// 检查登录状态
fetch('http://localhost:18060/api/v1/login/status')
  .then(response => response.json())
  .then(data => console.log(data))
  .catch(error => console.error('Error:', error));

// 搜索 Feeds
fetch('http://localhost:18060/api/v1/feeds/search', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({keyword: '美食'})
})
.then(response => response.json())
.then(data => console.log(data))
.catch(error => console.error('Error:', error));
```

## 健康检查

**GET /health**

检查服务是否正常运行。

#### 响应示例
```json
{
  "success": true,
  "data": {
    "status": "healthy",
    "service": "xiaohongshu-mcp",
    "account": "ai-report",
    "timestamp": "now"
  },
  "message": "服务正常"
}
```

## 注意事项

1. 所有 API 请求都需要确保服务已正确启动并运行。
2. 某些 API 需要提供有效的 `xsec_token`，这个 token 可以从登录后的会话中获取。
3. 发布内容时，图片和视频文件路径需要是服务可访问的本地路径。
4. 服务会自动管理登录状态，无需手动处理 Cookie。

## 服务管理

### 启动服务
```bash
./xiaohongshu-mcp-darwin-arm64
```

### 重启服务
```bash
pkill -f "xiaohongshu-mcp-darwin-arm64" && sleep 2 && ./xiaohongshu-mcp-darwin-arm64
```

### 查看服务日志
服务日志会输出到控制台，可以通过终端查看。

## 故障排除

1. **API 请求返回 500 错误**：检查服务是否正常运行，查看控制台日志获取详细错误信息。
2. **登录状态异常**：尝试调用 `/api/v1/login/logout` 删除 Cookies，然后重新登录。
3. **发布内容失败**：检查图片/视频文件路径是否正确，文件格式是否支持。

---

**更新时间**: 2024-01-12
**版本**: 1.0.0
