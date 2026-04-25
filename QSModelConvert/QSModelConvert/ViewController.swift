//
//  ViewController.swift
//  QSModelConvert
//
//  Created by MacM2 on 12/23/25.
//

import UIKit

class ViewController: UIViewController {
    
    private struct User: Codable {
        let name: String
        let age: Int
    }
    
    private let resultTextView: UITextView = {
        let textView = UITextView()
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.isEditable = false
        textView.isSelectable = true
        textView.font = .systemFont(ofSize: 16)
        textView.textColor = .label
        textView.backgroundColor = .secondarySystemBackground
        textView.layer.cornerRadius = 8
        textView.text = "点击上方按钮查看 ModelConvert 测试结果"
        textView.textContainerInset = UIEdgeInsets(top: 12, left: 10, bottom: 12, right: 10)
        return textView
    }()
    
    private var sampleJSON: [String: Any] {
        [
            "name": "Tom",
            "age": 18
        ]
    }
    
    private var sampleJSONString: String {
        """
        {
            "name": "Tom",
            "age": 18
        }
        """
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        let stackView = UIStackView(arrangedSubviews: [
            makeButton(title: "字典转模型", action: #selector(testJSONToModel)),
            makeButton(title: "字符串转模型", action: #selector(testStringToModel)),
            makeButton(title: "Data 转模型", action: #selector(testDataToModel)),
            makeButton(title: "模型转字典", action: #selector(testModelToJSON)),
            resultTextView
        ])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 14
        stackView.alignment = .fill
        
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -24),
            resultTextView.heightAnchor.constraint(greaterThanOrEqualToConstant: 220)
        ])
    }
    
    private func makeButton(title: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        var configuration = UIButton.Configuration.filled()
        configuration.title = title
        configuration.cornerStyle = .medium
        configuration.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16)
        button.configuration = configuration
        button.addTarget(self, action: action, for: .touchUpInside)
        
        return button
    }
    
    @objc private func testJSONToModel() {
        let user = ModelConvert.jsonToModel(sampleJSON, modelType: User.self)
        let result = """
        测试：字典转模型
        输入：\(sampleJSON)
        结果：\(user.map { "\($0)" } ?? "转换失败")
        """
        showResult(result)
    }
    
    @objc private func testStringToModel() {
        let user = ModelConvert.stringToModel(sampleJSONString, modelType: User.self)
        let result = """
        测试：字符串转模型
        输入：\(sampleJSONString)
        结果：\(user.map { "\($0)" } ?? "转换失败")
        """
        showResult(result)
    }
    
    @objc private func testDataToModel() {
        guard let data = sampleJSONString.data(using: .utf8) else {
            showResult("测试：Data 转模型\n输入：\(sampleJSONString)\n结果：转换失败")
            return
        }
        
        let user = ModelConvert.dataToModel(data, modelType: User.self)
        let result = """
        测试：Data 转模型
        输入：\(sampleJSONString)
        结果：\(user.map { "\($0)" } ?? "转换失败")
        """
        showResult(result)
    }
    
    @objc private func testModelToJSON() {
        let user = User(name: "Tom", age: 18)
        let dict = ModelConvert.modelToJSON(user)
        let result = """
        测试：模型转字典
        输入：\(user)
        结果：\(dict.map { "\($0)" } ?? "转换失败")
        """
        showResult(result)
    }
    
    private func showResult(_ message: String) {
        resultTextView.text = message
        print(message)
    }
}
