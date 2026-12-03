"
A Node is computational resource upon which artifacts may be deployed for execution. Nodes can be interconnected through communication paths to define network structures.
"
Class {
	#name : 'OPUMLNode',
	#superclass : 'OPUMLElement',
	#instVars : [
		'nestedNodes'
	],
	#category : 'OpenPonk-UML-Metamodel-Deployments',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Deployments'
}

{ #category : 'operations - Classifier' }
OPUMLNode >> allAttributes [
	^ (sharedGeneralizations at: #Classifier) allAttributes
]

{ #category : 'operations - Classifier' }
OPUMLNode >> allParents [
	^ (sharedGeneralizations at: #Classifier) allParents
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> attributes [
	"All of the Properties that are direct (i.e., not inherited or imported) attributes of the Classifier."
	self == self identity ifFalse: [ ^ self identity attributes ].
	^ self ownedAttributes asArray
]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLNode >> classifierBehavior [
	^ (sharedGeneralizations at: #BehavioredClassifier) classifierBehavior
]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLNode >> classifierBehavior: aBehavior [
	(sharedGeneralizations at: #BehavioredClassifier) classifierBehavior: aBehavior
]

{ #category : 'accessing - NamedElement' }
OPUMLNode >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLNode >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> collaborationUses [
	^ (sharedGeneralizations at: #Classifier) collaborationUses
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> collaborationUses: aCollaborationUse [
	(sharedGeneralizations at: #Classifier) collaborationUses: aCollaborationUse
]

{ #category : 'accessing - DeploymentTarget' }
OPUMLNode >> deployedElements [
	^ (sharedGeneralizations at: #DeploymentTarget) deployedElements
]

{ #category : 'accessing - DeploymentTarget' }
OPUMLNode >> deployments [
	^ (sharedGeneralizations at: #DeploymentTarget) deployments
]

{ #category : 'accessing - DeploymentTarget' }
OPUMLNode >> deployments: aDeployment [
	(sharedGeneralizations at: #DeploymentTarget) deployments: aDeployment
]

{ #category : 'accessing - Namespace' }
OPUMLNode >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLNode >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing - Class' }
OPUMLNode >> extensions [
	^ (sharedGeneralizations at: #Class) extensions
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> features [
	"Specifies each Feature directly defined in the classifier. Note that there may be members of the Classifier that are of the type Feature but are not included, e.g., inherited features."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity features ].
	collectedElements := OrderedCollection new.
	self ownedAttributes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedConnectors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedOperations do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedReceptions do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'operations - Classifier' }
OPUMLNode >> general [
	^ (sharedGeneralizations at: #Classifier) general
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> generalizations [
	^ (sharedGeneralizations at: #Classifier) generalizations
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> generalizations: aGeneralization [
	(sharedGeneralizations at: #Classifier) generalizations: aGeneralization
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> generals [
	^ (sharedGeneralizations at: #Classifier) generals
]

{ #category : 'accessing - Namespace' }
OPUMLNode >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> inheritedMembers [
	^ (sharedGeneralizations at: #Classifier) inheritedMembers
]

{ #category : 'initialization' }
OPUMLNode >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Class.
		sharedGeneralizations at: #DeploymentTarget.
	}
]

{ #category : 'initialization' }
OPUMLNode >> initializeSharedGeneralizations [
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Type put: (OPUMLType newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #TemplateableElement put: (OPUMLTemplateableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Classifier put: (OPUMLClassifier newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #StructuredClassifier put: (OPUMLStructuredClassifier newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #BehavioredClassifier put: (OPUMLBehavioredClassifier newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #EncapsulatedClassifier put: (OPUMLEncapsulatedClassifier newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Class put: (OPUMLClass newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DeploymentTarget put: (OPUMLDeploymentTarget newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Node put: self.
]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLNode >> interfaceRealizations [
	^ (sharedGeneralizations at: #BehavioredClassifier) interfaceRealizations
]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLNode >> interfaceRealizations: anInterfaceRealization [
	(sharedGeneralizations at: #BehavioredClassifier) interfaceRealizations: anInterfaceRealization
]

{ #category : 'accessing - Class' }
OPUMLNode >> isAbstract [
	^ (sharedGeneralizations at: #Class) isAbstract
]

{ #category : 'accessing - Class' }
OPUMLNode >> isAbstract: aBoolean [
	(sharedGeneralizations at: #Class) isAbstract: aBoolean
]

{ #category : 'accessing - Class' }
OPUMLNode >> isActive [
	^ (sharedGeneralizations at: #Class) isActive
]

{ #category : 'accessing - Class' }
OPUMLNode >> isActive: aBoolean [
	(sharedGeneralizations at: #Class) isActive: aBoolean
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> isFinalSpecialization [
	^ (sharedGeneralizations at: #Classifier) isFinalSpecialization
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> isFinalSpecialization: aBoolean [
	(sharedGeneralizations at: #Classifier) isFinalSpecialization: aBoolean
]

{ #category : 'accessing - RedefinableElement' }
OPUMLNode >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLNode >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing - Namespace' }
OPUMLNode >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self inheritedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self nestedClassifiers do: [ :each | collectedElements addIfNotPresent: each ].
	self nestedNodes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedAttributes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedBehaviors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedConnectors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedOperations do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedReceptions do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLNode >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLNode >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLNode >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLNode >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLNode >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing - Class' }
OPUMLNode >> nestedClassifiers [
	^ (sharedGeneralizations at: #Class) nestedClassifiers
]

{ #category : 'accessing - Class' }
OPUMLNode >> nestedClassifiers: aClassifier [
	(sharedGeneralizations at: #Class) nestedClassifiers: aClassifier
]

{ #category : 'accessing' }
OPUMLNode >> nestedNodes [
	"The Nodes that are defined (nested) within the Node."
	^ nestedNodes ifNil: [ nestedNodes := (OPUMLToManyLinks on: self identity) slotSelector: #nestedNodes; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLNode >> nestedNodes: aNode [
	"The Nodes that are defined (nested) within the Node."
	self nestedNodes replaceAllWith: aNode
]

{ #category : 'accessing - Class' }
OPUMLNode >> ownedAttributes [
	^ (sharedGeneralizations at: #Class) ownedAttributes
]

{ #category : 'accessing - Class' }
OPUMLNode >> ownedAttributes: aProperty [
	(sharedGeneralizations at: #Class) ownedAttributes: aProperty
]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLNode >> ownedBehaviors [
	^ (sharedGeneralizations at: #BehavioredClassifier) ownedBehaviors
]

{ #category : 'accessing - BehavioredClassifier' }
OPUMLNode >> ownedBehaviors: aBehavior [
	(sharedGeneralizations at: #BehavioredClassifier) ownedBehaviors: aBehavior
]

{ #category : 'accessing - StructuredClassifier' }
OPUMLNode >> ownedConnectors [
	^ (sharedGeneralizations at: #StructuredClassifier) ownedConnectors
]

{ #category : 'accessing - StructuredClassifier' }
OPUMLNode >> ownedConnectors: aConnector [
	(sharedGeneralizations at: #StructuredClassifier) ownedConnectors: aConnector
]

{ #category : 'accessing' }
OPUMLNode >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self collaborationUses do: [ :each | collectedElements addIfNotPresent: each ].
	self deployments do: [ :each | collectedElements addIfNotPresent: each ].
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self generalizations do: [ :each | collectedElements addIfNotPresent: each ].
	self interfaceRealizations do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self nestedClassifiers do: [ :each | collectedElements addIfNotPresent: each ].
	self nestedNodes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedAttributes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedBehaviors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedConnectors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedOperations do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedReceptions do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedTemplateSignature ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	self substitutions do: [ :each | collectedElements addIfNotPresent: each ].
	self templateBindings do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLNode >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self nestedClassifiers do: [ :each | collectedElements addIfNotPresent: each ].
	self nestedNodes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedAttributes do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedBehaviors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedConnectors do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedOperations do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedReceptions do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Class' }
OPUMLNode >> ownedOperations [
	^ (sharedGeneralizations at: #Class) ownedOperations
]

{ #category : 'accessing - Class' }
OPUMLNode >> ownedOperations: anOperation [
	(sharedGeneralizations at: #Class) ownedOperations: anOperation
]

{ #category : 'accessing - EncapsulatedClassifier' }
OPUMLNode >> ownedPorts [
	^ (sharedGeneralizations at: #EncapsulatedClassifier) ownedPorts
]

{ #category : 'accessing - Class' }
OPUMLNode >> ownedReceptions [
	^ (sharedGeneralizations at: #Class) ownedReceptions
]

{ #category : 'accessing - Class' }
OPUMLNode >> ownedReceptions: aReception [
	(sharedGeneralizations at: #Class) ownedReceptions: aReception
]

{ #category : 'accessing - Namespace' }
OPUMLNode >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLNode >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> ownedTemplateSignature [
	^ (sharedGeneralizations at: #Classifier) ownedTemplateSignature
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> ownedTemplateSignature: aRedefinableTemplateSignature [
	(sharedGeneralizations at: #Classifier) ownedTemplateSignature: aRedefinableTemplateSignature
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> ownedUseCases [
	^ (sharedGeneralizations at: #Classifier) ownedUseCases
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> ownedUseCases: anUseCase [
	(sharedGeneralizations at: #Classifier) ownedUseCases: anUseCase
]

{ #category : 'accessing - ParameterableElement' }
OPUMLNode >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLNode >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - Type' }
OPUMLNode >> package [
	^ (sharedGeneralizations at: #Type) package
]

{ #category : 'accessing - Type' }
OPUMLNode >> package: aPackage [
	(sharedGeneralizations at: #Type) package: aPackage
]

{ #category : 'accessing - Namespace' }
OPUMLNode >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLNode >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'operations - Classifier' }
OPUMLNode >> parents [
	^ (sharedGeneralizations at: #Classifier) parents
]

{ #category : 'accessing - StructuredClassifier' }
OPUMLNode >> parts [
	^ (sharedGeneralizations at: #StructuredClassifier) parts
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> powertypeExtents [
	^ (sharedGeneralizations at: #Classifier) powertypeExtents
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> powertypeExtents: aGeneralizationSet [
	(sharedGeneralizations at: #Classifier) powertypeExtents: aGeneralizationSet
]

{ #category : 'accessing - NamedElement' }
OPUMLNode >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> redefinedClassifiers [
	^ (sharedGeneralizations at: #Classifier) redefinedClassifiers
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> redefinedClassifiers: aClassifier [
	(sharedGeneralizations at: #Classifier) redefinedClassifiers: aClassifier
]

{ #category : 'accessing - RedefinableElement' }
OPUMLNode >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedClassifiers asArray
]

{ #category : 'accessing - RedefinableElement' }
OPUMLNode >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> representation [
	^ (sharedGeneralizations at: #Classifier) representation
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> representation: aCollaborationUse [
	(sharedGeneralizations at: #Classifier) representation: aCollaborationUse
]

{ #category : 'accessing - StructuredClassifier' }
OPUMLNode >> roles [
	"The roles that instances may play in this StructuredClassifier."
	self == self identity ifFalse: [ ^ self identity roles ].
	^ self ownedAttributes asArray
]

{ #category : 'subsetting' }
OPUMLNode >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #collaborationUses ifTrue: [ ^ #( #representation: ) ].
	aSlotSelector == #ownedBehaviors ifTrue: [ ^ #( #classifierBehavior: ) ].
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> substitutions [
	^ (sharedGeneralizations at: #Classifier) substitutions
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> substitutions: aSubstitution [
	(sharedGeneralizations at: #Classifier) substitutions: aSubstitution
]

{ #category : 'accessing - Class' }
OPUMLNode >> superClasses [
	^ (sharedGeneralizations at: #Class) superClasses
]

{ #category : 'accessing - TemplateableElement' }
OPUMLNode >> templateBindings [
	^ (sharedGeneralizations at: #TemplateableElement) templateBindings
]

{ #category : 'accessing - TemplateableElement' }
OPUMLNode >> templateBindings: aTemplateBinding [
	(sharedGeneralizations at: #TemplateableElement) templateBindings: aTemplateBinding
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> templateParameter [
	^ (sharedGeneralizations at: #Classifier) templateParameter
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> templateParameter: aClassifierTemplateParameter [
	(sharedGeneralizations at: #Classifier) templateParameter: aClassifierTemplateParameter
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> useCases [
	^ (sharedGeneralizations at: #Classifier) useCases
]

{ #category : 'accessing - Classifier' }
OPUMLNode >> useCases: anUseCase [
	(sharedGeneralizations at: #Classifier) useCases: anUseCase
]

{ #category : 'accessing - PackageableElement' }
OPUMLNode >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLNode >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
