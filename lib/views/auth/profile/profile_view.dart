import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_chat/controllers/profile_controller.dart';
import 'package:wave_chat/router/app_routes.dart';
import 'package:wave_chat/theme/app_theme.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back),
        ),
        actions: [
          Obx(
            () => TextButton(
              onPressed: controller.isEditing
              ? controller.toogleEditing
              :controller.toogleEditing,
                  
              child: Text(
                controller.isEditing ? 'Cancel' : "Edit",
                style: TextStyle(
                  color: controller.isEditing
                      ? AppTheme.errorColor
                      : AppTheme.primaryColor,
                ),
              ),
            ),
          ),
        ],
      ),

      body: Obx(() {
        final user = controller.currentUser;
        if (user == null) {
          return Center(
            child: CircularProgressIndicator(color: AppTheme.primaryColor),
          );
        }
        

        return SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            children: [
              Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundColor: AppTheme.primaryColor,
                        child: user.photoURL.isNotEmpty
                            ? ClipOval(
                                child: Image.network(
                                  user.photoURL,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return _buildDefaultAvatar(user);
                                  },
                                ),
                              )
                            : _buildDefaultAvatar(user),
                      ),
                  
                      if (controller.isEditing)
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: IconButton(
                              onPressed: () {
                                Get.snackbar('Info', 'Photo Update');
                              },
                              icon: Icon(
                                Icons.camera_alt_outlined,
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
              

              SizedBox(height: 16),
              Text(
                user.displayName,
                style: Theme.of(
                  Get.context!,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                user.email,
                style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondaryColor,
                ),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                decoration: BoxDecoration(
                  color: user.isOnline
                      ? AppTheme.successColor.withOpacity(0.1)
                      : AppTheme.textSecondaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 8,
                      width: 8,
                      decoration: BoxDecoration(
                        color: user.isOnline
                            ? AppTheme.successColor
                            : AppTheme.textSecondaryColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),

                    SizedBox(width: 6),
                    Text(
                      user.isOnline ? 'Online' : 'Offline',
                      style: Theme.of(Get.context!).textTheme.bodySmall
                          ?.copyWith(
                            color: user.isOnline
                                ? AppTheme.successColor
                                : AppTheme.textSecondaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Text(
                controller.getJoinedData(),
                style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondaryColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 32),
          Obx(
            () => Card(
              child: Padding(padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Personal Information",
                  style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
                     fontSize: 18,
                     fontWeight: FontWeight.w600
                     ),
                ),

                SizedBox(height: 20),
                TextFormField(
                  controller: controller.displayNameController,
                  enabled: controller.isEditing,
                  decoration: InputDecoration(
                    labelText: 'Name',
                    prefixIcon: Icon(Icons.person_outline_outlined),
                  ),
                ),
                SizedBox(height:16),
                      TextFormField(
                  controller: controller.emailController,
                  enabled: false,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                    helperText: 'Email can\'t be changed'
                  ),
                ),
                if (controller.isEditing) ...[
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: controller.isLoading
                    ? null
                    : controller.updateProfile,
                    child: controller.isLoading
                    ? SizedBox(
                      height: 20,
                      width:20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                    :Text("Changes Saved"),
                    )
                  )
                ]



                ],
              )
              ),
            ),
          ),

          SizedBox(height: 32),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    Icons.security_sharp,
                    color: AppTheme.primaryColor,
                  ),
                  title: Text("Change Password"),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () => Get.toNamed(AppRoutes.changePassword),
                ),
                Divider(height: 1,color: Colors.grey),
                ListTile(
                  leading: Icon(
                    Icons.delete_forever,
                    color: AppTheme.errorColor,
                  ),
                  title: Text("Delete Account"),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
                  onTap: controller.deleteAccount,
                ),
                 Divider(height: 1,color: Colors.grey),
                ListTile(
                  leading: Icon(
                    Icons.delete_forever,
                    color: AppTheme.errorColor,
                  ),
                  title: Text("Sign Out"),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
                  onTap: controller.signOut,
                ),
              ],
            )
          ),
          SizedBox(height: 20),
          Text(
            "Wave Chat v1.0.0",
            style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondaryColor,
            ),
          ),
        ],
              ),
    
        );
      }),
    );
  }

  Widget _buildDefaultAvatar(dynamic user) {
    return Text(
      user.displayName.isNotEmpty ? user.displayName[0].toUpperCase() : '?',
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
        fontSize: 32,
      ),
    );
  }
}
