"
An Operation is a BehavioralFeature of a Classifier that specifies the name, type, parameters, and constraints for invoking an associated Behavior. An Operation may invoke both the execution of method behaviors as well as other behavioral responses. Operation specializes TemplateableElement in order to support specification of template operations and bound operations. Operation specializes ParameterableElement to specify that an operation can be exposed as a formal template parameter, and provided as an actual parameter in a binding of a template.
"
Class {
	#name : 'OPUMLOperation',
	#superclass : 'OPUMLElement',
	#instVars : [
		'bodyCondition',
		'owningClass',
		'datatype',
		'interface',
		'isQuery',
		'ownedParameters',
		'postconditions',
		'preconditions',
		'raisedExceptions',
		'redefinedOperations',
		'templateParameter'
	],
	#category : 'OpenPonk-UML-Metamodel-Classification',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Classification'
}

{ #category : 'accessing' }
OPUMLOperation >> bodyCondition [
	"An optional Constraint on the result values of an invocation of this Operation."
	^ bodyCondition
]

{ #category : 'accessing' }
OPUMLOperation >> bodyCondition: aConstraint [
	"An optional Constraint on the result values of an invocation of this Operation."
	| anOldBodyCondition |
	anOldBodyCondition := bodyCondition.
	bodyCondition := aConstraint.
	(OPUMLToOneLink on: self identity slot: #bodyCondition:)
		beComposite;
		beNamespaceMember;
		supersetSelectors: #( #ownedRules );
		updateFrom: anOldBodyCondition to: bodyCondition
]

{ #category : 'accessing - NamedElement' }
OPUMLOperation >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLOperation >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLOperation >> concurrency [
	^ (sharedGeneralizations at: #BehavioralFeature) concurrency
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLOperation >> concurrency: aCallConcurrencyKind [
	(sharedGeneralizations at: #BehavioralFeature) concurrency: aCallConcurrencyKind
]

{ #category : 'accessing' }
OPUMLOperation >> datatype [
	"The DataType that owns this Operation, if any."
	^ datatype
]

{ #category : 'accessing' }
OPUMLOperation >> datatype: aDataType [
	"The DataType that owns this Operation, if any."
	| anOldDatatype |
	anOldDatatype := datatype.
	datatype := aDataType.
	(OPUMLToOneLink on: self identity slot: #datatype:)
		oppositeToMany: #ownedOperations;
		updateFrom: anOldDatatype to: datatype
]

{ #category : 'accessing - Namespace' }
OPUMLOperation >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLOperation >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing - Feature' }
OPUMLOperation >> featuringClassifier [
	"The Classifiers that have this Feature as a feature."
	self == self identity ifFalse: [ ^ self identity featuringClassifier ].
	self datatype ifNotNil: [ :eachElement | ^ eachElement ].
	self interface ifNotNil: [ :eachElement | ^ eachElement ].
	^ self owningClass
]

{ #category : 'accessing - Namespace' }
OPUMLOperation >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'initialization' }
OPUMLOperation >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #TemplateableElement.
		sharedGeneralizations at: #ParameterableElement.
		sharedGeneralizations at: #BehavioralFeature.
	}
]

{ #category : 'initialization' }
OPUMLOperation >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Feature put: (OPUMLFeature newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #TemplateableElement put: (OPUMLTemplateableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #BehavioralFeature put: (OPUMLBehavioralFeature newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Operation put: self.
]

{ #category : 'accessing' }
OPUMLOperation >> interface [
	"The Interface that owns this Operation, if any."
	^ interface
]

{ #category : 'accessing' }
OPUMLOperation >> interface: anInterface [
	"The Interface that owns this Operation, if any."
	| anOldInterface |
	anOldInterface := interface.
	interface := anInterface.
	(OPUMLToOneLink on: self identity slot: #interface:)
		oppositeToMany: #ownedOperations;
		updateFrom: anOldInterface to: interface
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLOperation >> isAbstract [
	^ (sharedGeneralizations at: #BehavioralFeature) isAbstract
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLOperation >> isAbstract: aBoolean [
	(sharedGeneralizations at: #BehavioralFeature) isAbstract: aBoolean
]

{ #category : 'operations - stubs' }
OPUMLOperation >> isConsistentWithStub [
	"The query isConsistentWith() specifies, for any two Operations in a context in which redefinition is possible, whether redefinition would be consistent. A redefining operation is consistent with a redefined operation if
it has the same number of owned parameters, and for each parameter the following holds:

- Direction, ordering and uniqueness are the same.
- The corresponding types are covariant, contravariant or invariant.
- The multiplicities are compatible, depending on the parameter direction."
	
	"pre: {OCL} redefiningElement.isRedefinitionContextValid(self)"
	"{OCL} result = (redefiningElement.oclIsKindOf(Operation) and
let op : Operation = redefiningElement.oclAsType(Operation) in
	self.ownedParameter->size() = op.ownedParameter->size() and
	Sequence{1..self.ownedParameter->size()}->
		forAll(i |  
		  let redefiningParam : Parameter = op.ownedParameter->at(i),
               redefinedParam : Parameter = self.ownedParameter->at(i) in
                 (redefiningParam.isUnique = redefinedParam.isUnique) and
                 (redefiningParam.isOrdered = redefinedParam. isOrdered) and
                 (redefiningParam.direction = redefinedParam.direction) and
                 (redefiningParam.type.conformsTo(redefinedParam.type) or
                     redefinedParam.type.conformsTo(redefiningParam.type)) and
                 (redefiningParam.direction = ParameterDirectionKind::inout implies
                         (redefinedParam.compatibleWith(redefiningParam) and
                         redefiningParam.compatibleWith(redefinedParam))) and
                 (redefiningParam.direction = ParameterDirectionKind::_'in' implies
                         redefinedParam.compatibleWith(redefiningParam)) and
                 ((redefiningParam.direction = ParameterDirectionKind::out or
                      redefiningParam.direction = ParameterDirectionKind::return) implies
                         redefiningParam.compatibleWith(redefinedParam))
		))"
	
	self notYetImplemented

]

{ #category : 'accessing - RedefinableElement' }
OPUMLOperation >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLOperation >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing' }
OPUMLOperation >> isOrdered [
	"Specifies whether the return parameter is ordered or not, if present.  This information is derived from the return result for this Operation."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLOperation >> isOrderedStub [
	"If this operation has a return parameter, isOrdered equals the value of isOrdered for that parameter. Otherwise isOrdered is false."
	
	"{OCL} result = (if returnResult()->notEmpty() then returnResult()-> exists(isOrdered) else false endif)"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLOperation >> isQuery [
	"Specifies whether an execution of the BehavioralFeature leaves the state of the system unchanged (isQuery=true) or whether side effects may occur (isQuery=false)."
	^ isQuery ifNil: [ isQuery := false ]
]

{ #category : 'accessing' }
OPUMLOperation >> isQuery: aBoolean [
	"Specifies whether an execution of the BehavioralFeature leaves the state of the system unchanged (isQuery=true) or whether side effects may occur (isQuery=false)."
	isQuery := aBoolean
]

{ #category : 'accessing - Feature' }
OPUMLOperation >> isStatic [
	^ (sharedGeneralizations at: #Feature) isStatic
]

{ #category : 'accessing - Feature' }
OPUMLOperation >> isStatic: aBoolean [
	(sharedGeneralizations at: #Feature) isStatic: aBoolean
]

{ #category : 'accessing' }
OPUMLOperation >> isUnique [
	"Specifies whether the return parameter is unique or not, if present. This information is derived from the return result for this Operation."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLOperation >> isUniqueStub [
	"If this operation has a return parameter, isUnique equals the value of isUnique for that parameter. Otherwise isUnique is true."
	
	"{OCL} result = (if returnResult()->notEmpty() then returnResult()->exists(isUnique) else true endif)"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLOperation >> lower [
	"Specifies the lower multiplicity of the return parameter, if present. This information is derived from the return result for this Operation."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLOperation >> lowerStub [
	"If this operation has a return parameter, lower equals the value of lower for that parameter. Otherwise lower has no value."
	
	"{OCL} result = (if returnResult()->notEmpty() then returnResult()->any(true).lower else null endif)"
	
	self notYetImplemented

]

{ #category : 'accessing - Namespace' }
OPUMLOperation >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLOperation >> methods [
	^ (sharedGeneralizations at: #BehavioralFeature) methods
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLOperation >> methods: aBehavior [
	(sharedGeneralizations at: #BehavioralFeature) methods: aBehavior
]

{ #category : 'accessing - NamedElement' }
OPUMLOperation >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLOperation >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLOperation >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLOperation >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLOperation >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLOperation >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedTemplateSignature ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	self templateBindings do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLOperation >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLOperation >> ownedParameterSets [
	^ (sharedGeneralizations at: #BehavioralFeature) ownedParameterSets
]

{ #category : 'accessing - BehavioralFeature' }
OPUMLOperation >> ownedParameterSets: aParameterSet [
	(sharedGeneralizations at: #BehavioralFeature) ownedParameterSets: aParameterSet
]

{ #category : 'accessing' }
OPUMLOperation >> ownedParameters [
	"The parameters owned by this Operation."
	^ ownedParameters ifNil: [ ownedParameters := (OPUMLToManyLinks on: self identity opposite: #operation:) slotSelector: #ownedParameters; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLOperation >> ownedParameters: aParameter [
	"The parameters owned by this Operation."
	self ownedParameters replaceAllWith: aParameter
]

{ #category : 'accessing - Namespace' }
OPUMLOperation >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLOperation >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - TemplateableElement' }
OPUMLOperation >> ownedTemplateSignature [
	^ (sharedGeneralizations at: #TemplateableElement) ownedTemplateSignature
]

{ #category : 'accessing - TemplateableElement' }
OPUMLOperation >> ownedTemplateSignature: aTemplateSignature [
	(sharedGeneralizations at: #TemplateableElement) ownedTemplateSignature: aTemplateSignature
]

{ #category : 'accessing' }
OPUMLOperation >> owningClass [
	"The Class that owns this operation, if any."
	^ owningClass
]

{ #category : 'accessing' }
OPUMLOperation >> owningClass: aClass [
	"The Class that owns this operation, if any."
	| anOldOwningClass |
	anOldOwningClass := owningClass.
	owningClass := aClass.
	(OPUMLToOneLink on: self identity slot: #owningClass:)
		oppositeToMany: #ownedOperations;
		updateFrom: anOldOwningClass to: owningClass
]

{ #category : 'accessing - ParameterableElement' }
OPUMLOperation >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLOperation >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - Namespace' }
OPUMLOperation >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLOperation >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'accessing' }
OPUMLOperation >> postconditions [
	"An optional set of Constraints specifying the state of the system when the Operation is completed."
	^ postconditions ifNil: [ postconditions := (OPUMLToManyLinks on: self identity) slotSelector: #postconditions; beComposite; beNamespaceMember; supersetSelectors: #( #ownedRules ); yourself ]
]

{ #category : 'accessing' }
OPUMLOperation >> postconditions: aConstraint [
	"An optional set of Constraints specifying the state of the system when the Operation is completed."
	self postconditions replaceAllWith: aConstraint
]

{ #category : 'accessing' }
OPUMLOperation >> preconditions [
	"An optional set of Constraints on the state of the system when the Operation is invoked."
	^ preconditions ifNil: [ preconditions := (OPUMLToManyLinks on: self identity) slotSelector: #preconditions; beComposite; beNamespaceMember; supersetSelectors: #( #ownedRules ); yourself ]
]

{ #category : 'accessing' }
OPUMLOperation >> preconditions: aConstraint [
	"An optional set of Constraints on the state of the system when the Operation is invoked."
	self preconditions replaceAllWith: aConstraint
]

{ #category : 'accessing - NamedElement' }
OPUMLOperation >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing' }
OPUMLOperation >> raisedExceptions [
	"The Types representing exceptions that may be raised during an invocation of this operation."
	^ raisedExceptions ifNil: [ raisedExceptions := OrderedCollection new ]
]

{ #category : 'accessing' }
OPUMLOperation >> raisedExceptions: aType [
	"The Types representing exceptions that may be raised during an invocation of this operation."
	raisedExceptions := aType
]

{ #category : 'accessing - RedefinableElement' }
OPUMLOperation >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedOperations asArray
]

{ #category : 'accessing' }
OPUMLOperation >> redefinedOperations [
	"The Operations that are redefined by this Operation."
	^ redefinedOperations ifNil: [ redefinedOperations := OrderedCollection new ]
]

{ #category : 'accessing' }
OPUMLOperation >> redefinedOperations: anOperation [
	"The Operations that are redefined by this Operation."
	redefinedOperations := anOperation
]

{ #category : 'accessing - RedefinableElement' }
OPUMLOperation >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	collectedElements := OrderedCollection new.
	self datatype ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self interface ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self owningClass ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'operations - stubs' }
OPUMLOperation >> returnResultStub [
	"The query returnResult() returns the set containing the return parameter of the Operation if one exists, otherwise, it returns an empty set"
	
	"{OCL} result = (ownedParameter->select (direction = ParameterDirectionKind::return))"
	
	self notYetImplemented

]

{ #category : 'subsetting' }
OPUMLOperation >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #ownedRules ifTrue: [ ^ #( #bodyCondition: #postconditions #preconditions ) ].
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing - TemplateableElement' }
OPUMLOperation >> templateBindings [
	^ (sharedGeneralizations at: #TemplateableElement) templateBindings
]

{ #category : 'accessing - TemplateableElement' }
OPUMLOperation >> templateBindings: aTemplateBinding [
	(sharedGeneralizations at: #TemplateableElement) templateBindings: aTemplateBinding
]

{ #category : 'accessing' }
OPUMLOperation >> templateParameter [
	"The OperationTemplateParameter that exposes this element as a formal parameter."
	^ templateParameter
]

{ #category : 'accessing' }
OPUMLOperation >> templateParameter: anOperationTemplateParameter [
	"The OperationTemplateParameter that exposes this element as a formal parameter."
	| anOldTemplateParameter |
	anOldTemplateParameter := templateParameter.
	templateParameter := anOperationTemplateParameter.
	(OPUMLToOneLink on: self identity slot: #templateParameter:)
		oppositeToOne: #parameteredElement:;
		updateFrom: anOldTemplateParameter to: templateParameter
]

{ #category : 'accessing' }
OPUMLOperation >> type [
	"The return type of the operation, if present. This information is derived from the return result for this Operation."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLOperation >> typeStub [
	"If this operation has a return parameter, type equals the value of type for that parameter. Otherwise type has no value."
	
	"{OCL} result = (if returnResult()->notEmpty() then returnResult()->any(true).type else null endif)"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLOperation >> upper [
	"The upper multiplicity of the return parameter, if present. This information is derived from the return result for this Operation."
	^ nil
]

{ #category : 'operations - stubs' }
OPUMLOperation >> upperStub [
	"If this operation has a return parameter, upper equals the value of upper for that parameter. Otherwise upper has no value."
	
	"{OCL} result = (if returnResult()->notEmpty() then returnResult()->any(true).upper else null endif)"
	
	self notYetImplemented

]

{ #category : 'accessing - NamedElement' }
OPUMLOperation >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLOperation >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
