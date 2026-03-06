# **KẾ HOẠCH DỰ ÁN: J-NEURO NOTEBOOK (JAVA SWING EDITION)**

**Ngày lập:** 21/01/2026 | **Vai trò:** AI Engineer | **Platform:** Windows Desktop (Java)

## **1\. Tổng quan & Tính cấp thiết**

### **Tên dự án: J-Neuro Notebook (Java-based Neural Knowledge Hub)**

**Mô tả:** Một ứng dụng Desktop thuần Java (Swing) hoạt động như một "Bộ não thứ hai", kết nối với Server AI cá nhân (Colab).

### **Tại sao lại là Java Swing vào năm 2026?**

1. **Tính ổn định (Stability):** Swing là thư viện GUI già cỗi nhưng cực kỳ ổn định, chạy trên mọi máy có JRE mà không cần cài đặt Python environment phức tạp cho người dùng cuối.  
2. **Legacy Modernization (Tính cấp thiết):** Rất nhiều phần mềm quản lý điện lưới, viễn thông hiện tại (được viết bằng Java từ 2010-2020) cần tích hợp AI. Dự án này là Proof-of-Concept (POC) hoàn hảo để chứng minh bạn có thể nhúng AI vào các hệ thống Legacy.  
3. **Cross-Platform:** "Write Once, Run Anywhere" – Chạy tốt trên cả Windows, Linux và MacOS.

## **2\. Kiến trúc Hệ thống (System Architecture)**

Mô hình: **Client-Server (RESTful API)**

### **A. Client Side (Máy tính Cá nhân \- Java Swing)**

Ứng dụng sẽ hoạt động như một **Thin Client** thông minh.

* **Ngôn ngữ:** Java (JDK 17 LTS hoặc 21).  
* **Giao diện (GUI):** **Java Swing** (javax.swing.\*).  
* **Xử lý mạng:** OkHttp hoặc Java 11 HttpClient (để gọi API Colab).  
* **Xử lý JSON:** Gson hoặc Jackson (để parse dữ liệu config/chat).  
* **Xử lý File:** Apache POI (Xuất Word/Đọc Docx), Apache PDFBox (Đọc PDF).  
* **Database Local:** SQLite (qua JDBC) để lưu User và Lịch sử chat.

### **B. Server Side (Google Colab Pro)**

* **AI Core:** Python \+ Gemma 2 9B (Quantized).  
* **API Layer:** FastAPI \+ PyNgrok (Tạo đường hầm kết nối về Java App).  
* **RAG Processing:** Vì Java xử lý Vector phức tạp hơn Python, ta sẽ đẩy phần "Embedding" nặng nhọc lên Server (hoặc dùng thư viện **LangChain4j** nếu muốn chạy Local thực sự).  
  * *Phương án chốt:* Để giữ đúng chất Swing nhẹ nhàng, App Java sẽ gửi text thô lên, Server Colab thực hiện Vector Search và trả về kết quả.

## **3\. Thiết kế Giao diện & Chức năng (Swing Components)**

Dựa trên tài liệu tutorialspoint/swing, giao diện sẽ sử dụng các component sau:

### **Màn hình 1: Login & Authentication (CardLayout)**

* **Panel:** JPanel sử dụng GridBagLayout để căn giữa.  
* **Components:** JLabel (Logo), JTextField (User), JPasswordField (Pass), JButton (Login/Register).  
* **Logic:**  
  * Đọc file users.json hoặc Database SQLite cục bộ.  
  * Hỗ trợ tạo profile user mới \-\> Tạo thư mục riêng trên ổ cứng.  
  * **Quên mật khẩu:** Nhập "Secret Key" (được cấp khi tạo nick) vào JOptionPane.showInputDialog.

### **Màn hình 2: Main Workbench (BorderLayout)**

#### **Khu vực Trái: Sidebar (JSplitPane \- Left)**

* **User Info:** JPanel chứa Avatar và nút Logout.  
* **History List:** JList\<String\> hiển thị danh sách các phiên chat cũ (lưu trong SQLite).  
* **File Explorer:** JTree. Hiển thị thư mục tài liệu của người dùng hiện tại (Local Folder).  
  * *Sự kiện:* Kéo thả file từ Windows Explorer vào JTree (Dùng DropTarget).

#### **Khu vực Giữa: Chat Zone (JSplitPane \- Center)**

* **Chat Display:** JEditorPane hoặc JTextPane (set ContentType là text/html).  
  * *Lý do:* Để hiển thị được in đậm, màu sắc, code block (dạng HTML đơn giản) mà AI trả về.  
  * Bọc trong JScrollPane để cuộn.  
* **Suggestion Chips:** JPanel (FlowLayout) chứa các JButton nhỏ.  
  * *Logic:* Dựa trên nội dung file vừa chọn bên JTree, hiển thị 3 câu hỏi gợi ý.  
* **Input Area:** JTextArea (gõ câu hỏi) \+ JButton (Gửi).

#### **Khu vực Phải: Notebook & Tools (JSplitPane \- Right)**

* **Tabbed Interface:** JTabbedPane.  
  * **Tab 1 \- Note:** JTextArea lớn. Nơi người dùng copy câu trả lời hay vào để edit.  
  * **Tab 2 \- Settings:** Cài đặt URL Ngrok, chỉnh Font size.  
* **Action Bar:** JToolBar ở trên cùng.  
  * Nút: "Save Note", "Export to Word (.docx)".

## **4\. Chi tiết Công nghệ & Thư viện (Java Dependencies)**

Để dự án chạy được chuyên nghiệp, bạn cần dùng Maven/Gradle để kéo các thư viện sau:

1. **Giao diện:** FlatLaf (Mặc dù dùng Swing, nhưng FlatLaf giúp giao diện phẳng, hiện đại như IntelliJ IDEA, không bị cũ kỹ như giao diện mặc định).  
2. **Mạng (Network):** com.squareup.okhttp3:okhttp (Gọi API mượt mà hơn HttpURLConnection truyền thống).  
3. **Dữ liệu (JSON):** com.google.code.gson:gson.  
4. **Tài liệu (Office):**  
   * org.apache.poi:poi-ooxml (Xử lý Word).  
   * org.apache.pdfbox:pdfbox (Đọc PDF lấy text).  
5. **Cơ sở dữ liệu:** org.xerial:sqlite-jdbc.

## **5\. Quy trình Hoạt động (Workflow)**

1. **Khởi động:**  
   * App Java chạy, kiểm tra file config.properties.  
   * Hiện form Login.  
2. **Đăng nhập & Load Data:**  
   * User "Kỹ Sư A" đăng nhập.  
   * App trỏ đường dẫn lưu trữ về: C:/MyAIApp/Users/EngineerA/.  
   * Load lịch sử chat từ history.db vào JList.  
3. **RAG Workflow (Hybrid):**  
   * User chọn file Technical\_Report.pdf trong JTree.  
   * Java dùng **PDFBox** đọc text \-\> Gửi text này lên API /upload\_context trên Colab.  
   * Colab nhận text \-\> Vector hóa \-\> Lưu vào Memory tạm thời.  
   * User hỏi: "Tóm tắt báo cáo".  
   * Java gửi câu hỏi \-\> Colab (Gemma 9B) trả lời \-\> Java hiển thị lên JEditorPane.  
4. **Lưu trữ & Xuất bản:**  
   * User thấy câu trả lời hay \-\> Bấm "Add to Note".  
   * Nội dung copy sang JTextArea bên phải.  
   * User bấm "Export Word" \-\> Java dùng **Apache POI** ghi file .docx xuống máy.

## **6\. Lộ trình triển khai (Dev Plan)**

* **Giai đoạn 1 (Java Core):** Thiết kế khung GUI bằng Swing (JFrame, JPanel, Layouts). Chưa cần logic AI. Đảm bảo Login/Logout chuyển màn hình mượt mà.  
* **Giai đoạn 2 (Data Layer):** Làm tính năng đọc file PDF/Word tại máy local. Cấu hình SQLite lưu tin nhắn.  
* **Giai đoạn 3 (AI Connection):** Viết Client HTTP trong Java để gọi Hello World tới Colab. Sau đó nâng cấp lên gọi Chat endpoint.  
* **Giai đoạn 4 (Advanced):** Tích hợp JEditorPane hiển thị HTML đẹp, và chức năng Export Word.